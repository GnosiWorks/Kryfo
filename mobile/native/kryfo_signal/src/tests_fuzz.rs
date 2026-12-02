// SPDX-License-Identifier: GPL-3.0-or-later
// time boxed fuzz of every frame a stranger can hand us (KIN4, KHL1, KHB1,
// KDL2, KDB1, moves) and the signal calls that read what came over the
// wire. KRYFO_FUZZ_SECS=600 runs each for that long; without it a few
// hundred rounds run with the suite. each round is made from the seed and
// its number alone, so KRYFO_FUZZ_ONE=<n> plays one round again
use std::time::{Duration, Instant};

use crate::formats::KINDS;
use crate::tests::{Rng, fixture, mutate, raw, w};
use crate::tests_formats::{Vector, file};
use crate::*;

const SEED: u64 = 0x6b72_7966_6f5f_6675;

struct Budget {
    until: Option<Instant>,
    rounds: u64,
    one: Option<u64>,
}

impl Budget {
    fn of_env(rounds: u64) -> Self {
        let secs = std::env::var("KRYFO_FUZZ_SECS")
            .ok()
            .and_then(|s| s.parse::<u64>().ok());
        let one = std::env::var("KRYFO_FUZZ_ONE")
            .ok()
            .and_then(|s| s.parse::<u64>().ok());
        Budget {
            until: secs.map(|s| Instant::now() + Duration::from_secs(s)),
            rounds,
            one,
        }
    }

    // round numbers to play, until the time or the count runs out
    fn each(&self, mut round: impl FnMut(u64, &mut Rng)) -> u64 {
        if let Some(n) = self.one {
            round(n, &mut rng_of(n));
            return 1;
        }
        let mut n = 0;
        loop {
            match self.until {
                Some(t) if Instant::now() >= t => return n,
                None if n >= self.rounds => return n,
                _ => {}
            }
            round(n, &mut rng_of(n));
            n += 1;
        }
    }
}

// splitmix64 of the round number, so no round depends on the one before
fn rng_of(n: u64) -> Rng {
    let mut z = SEED.wrapping_add(n.wrapping_mul(0x9e37_79b9_7f4a_7c15));
    z = (z ^ (z >> 30)).wrapping_mul(0xbf58_476d_1ce4_e5b9);
    z = (z ^ (z >> 27)).wrapping_mul(0x94d0_49bb_1331_11eb);
    Rng((z ^ (z >> 31)) | 1)
}

// mutations that hit what a frame's fields are made of: lengths, counts,
// flags, the edges of the frame, and pieces of other frames
fn hurt(rng: &mut Rng, b: &[u8], others: &[Vector]) -> Vec<u8> {
    let mut v = b.to_vec();
    for _ in 0..1 + rng.below(3) {
        match rng.below(7) {
            0 | 1 => v = mutate(rng, &v),
            2 if v.len() >= 2 => {
                // a big endian u16 or u32 at a random place set to an edge
                let i = rng.below(v.len() - 1);
                let edge: [u8; 4] = match rng.below(5) {
                    0 => [0, 0, 0, 0],
                    1 => [0xff, 0xff, 0xff, 0xff],
                    2 => [0, 0, 0, 1],
                    3 => [0x7f, 0xff, 0xff, 0xff],
                    _ => (v.len() as u32 + rng.below(3) as u32).to_be_bytes(),
                };
                let n = (v.len() - i).min(if rng.below(2) == 0 { 2 } else { 4 });
                v[i..i + n].copy_from_slice(&edge[4 - n..]);
            }
            3 if !others.is_empty() => {
                // a piece of another frame in place of a piece of this one
                let o = &others[rng.below(others.len())].bytes;
                if o.is_empty() {
                    continue;
                }
                let from = rng.below(o.len());
                let n = rng.below(o.len() - from) + 1;
                let at = rng.below(v.len() + 1);
                let cut = rng.below(v.len() - at + 1);
                v.splice(at..at + cut, o[from..from + n].iter().copied());
            }
            4 if !v.is_empty() => {
                // a run of the frame repeated, or cut out
                let at = rng.below(v.len());
                let n = rng.below((v.len() - at).min(64)) + 1;
                if rng.below(2) == 0 {
                    let run: Vec<u8> = v[at..at + n].to_vec();
                    v.splice(at..at, run);
                } else {
                    v.drain(at..at + n);
                }
            }
            5 if !v.is_empty() => {
                let i = rng.below(v.len());
                v[i] = [0, 1, 0x7f, 0x80, 0xff][rng.below(5)];
            }
            _ => v.truncate(rng.below(v.len() + 1)),
        }
    }
    v
}

fn context_of(kind: &str) -> Option<&'static [u8]> {
    Some(match kind {
        "invite" => b"invite",
        "hello" => b"hello",
        "heal" => b"heal",
        "device-list" => b"device-list",
        _ => return None,
    })
}

// one parse, which must end, and end the same way twice
fn parse_twice(kind: &str, b: &[u8], id: Option<&[u8]>) {
    let input = w().bytes(kind.as_bytes()).bytes(b).opt(id).done();
    let t = Instant::now();
    raw(parse, &input);
    assert!(
        t.elapsed() < Duration::from_secs(2),
        "a parse of {} bytes took {:?}",
        b.len(),
        t.elapsed()
    );
    let a = crate::tests_formats::parse_of(kind, b, id);
    let c = crate::tests_formats::parse_of(kind, b, id);
    assert_eq!(a, c, "{kind} parsed two ways");
}

#[test]
fn fuzz_frames() {
    let f = file();
    let goods: Vec<Vector> = f.vectors.iter().filter(|v| v.want.is_none()).cloned().collect();
    let all = f.vectors.clone();
    let ids = &f.keys.ids;
    let n = Budget::of_env(400).each(|_, rng| {
        let v = &all[rng.below(all.len())];
        let id = v.identity.map(|n| f.keys.id(n).public.clone());
        let kind = if rng.below(8) == 0 {
            KINDS[rng.below(KINDS.len())].0
        } else {
            v.kind
        };
        let id = if kind == "device-bundle" {
            id.or_else(|| Some(ids[rng.below(ids.len())].1.public.clone()))
        } else {
            None
        };
        let mut b = hurt(rng, &v.bytes, &goods);
        // signed again by whichever test key the body names, so the parse
        // goes past the outer signature into the fields under it
        if let Some(ctx) = context_of(kind)
            && b.len() > 64
            && rng.below(3) != 0
        {
            let body = &b[..b.len() - 64];
            let signer = ids.iter().find(|(_, k)| {
                body.windows(k.public.len()).any(|x| x == k.public.as_slice())
            });
            if let Some((_, k)) = signer {
                let sig = k.raw_sign(ctx, body);
                let len = b.len();
                b[len - 64..].copy_from_slice(&sig);
            }
        }
        parse_twice(kind, &b, id.as_deref());
        // the whole call's own framing, around it
        if rng.below(4) == 0 {
            let input = w().bytes(kind.as_bytes()).bytes(&b).opt(id.as_deref()).done();
            raw(parse, &mutate(rng, &input));
        }
    });
    eprintln!("fuzz_frames: {n} rounds");
}

// a signed frame that parses holds its signature: every honest vector,
// re-signed with a key that is not its own, is refused
#[test]
fn fuzz_frames_signed_by_another_key() {
    let f = file();
    let ids = &f.keys.ids;
    for v in f.vectors.iter().filter(|v| v.want.is_none()) {
        let Some(ctx) = context_of(v.kind) else {
            continue;
        };
        let body = &v.bytes[..v.bytes.len() - 64];
        for (name, k) in ids {
            if body.windows(k.public.len()).any(|x| x == k.public.as_slice()) {
                continue;
            }
            let mut b = v.bytes.clone();
            let len = b.len();
            b[len - 64..].copy_from_slice(&k.raw_sign(ctx, body));
            assert!(
                crate::tests_formats::parse_of(v.kind, &b, None).is_err(),
                "{} signed by {name} was taken",
                v.name
            );
        }
    }
}

// the signal calls that read what a peer sent: their framing, and the
// message, record and bundle bytes inside good framing
#[test]
fn fuzz_signal_calls() {
    let f = fixture();
    let cases: Vec<(Op, &str, Box<dyn Fn(&[u8]) -> Vec<u8>>)> = vec![
        (
            prekey_message_info,
            "m1",
            Box::new(|m: &[u8]| w().bytes(m).done()),
        ),
        (session_info, "bob_rec", Box::new(|r: &[u8]| w().bytes(r).done())),
        (
            decrypt_signal,
            "m3",
            Box::new(|m: &[u8]| {
                let f = fixture();
                w().bytes(&f["bob_id"])
                    .u32(22)
                    .bytes(&f["bob_rec"])
                    .bytes(m)
                    .opt(None)
                    .done()
            }),
        ),
        (
            decrypt_signal,
            "bob_rec",
            Box::new(|r: &[u8]| {
                let f = fixture();
                w().bytes(&f["bob_id"])
                    .u32(22)
                    .bytes(r)
                    .bytes(&f["m3"])
                    .opt(None)
                    .done()
            }),
        ),
        (
            session_promote,
            "bob_rec",
            Box::new(|r: &[u8]| {
                let f = fixture();
                w().bytes(r).bytes(&f["bob_rec"]).done()
            }),
        ),
        (
            session_drop_below,
            "bob_rec",
            Box::new(|r: &[u8]| w().bytes(r).u32(3).done()),
        ),
    ];
    let cases: Vec<_> = cases.into_iter().filter(|c| f.contains_key(c.1)).collect();
    assert!(!cases.is_empty(), "no fixture to start from");
    let n = Budget::of_env(300).each(|_, rng| {
        let (op, key, make) = &cases[rng.below(cases.len())];
        let inner = hurt(rng, &f[*key], &[]);
        let input = make(&inner);
        let t = Instant::now();
        raw(*op, &input);
        if rng.below(4) == 0 {
            raw(*op, &mutate(rng, &input));
        }
        assert!(t.elapsed() < Duration::from_secs(2), "{key}: {:?}", t.elapsed());
    });
    eprintln!("fuzz_signal_calls: {n} rounds");
}
