// SPDX-License-Identifier: GPL-3.0-or-later
//! kryfo-parse: the process that reads files nobody vouches for, apart
//! from the app. it holds no key, no path and no socket: it locks itself
//! down (sandbox.rs), then answers one request at a time on its two pipes
//! (wire.rs) until the app closes them or ends it. the parsers move in
//! here one by one; a file that breaks one breaks this process only

mod sandbox;
mod wire;

use std::io::{self, Write};
use std::process::exit;

fn main() {
    let (held, landlock) = match sandbox::lock_down() {
        Ok(held) => held,
        // never open: no lock-down, no helper
        Err(_) => exit(3),
    };
    let mut from = io::stdin().lock();
    let mut to = io::stdout().lock();
    loop {
        let (kind, body) = match wire::request(&mut from) {
            Ok(r) => r,
            Err(wire::Bad::Closed) => exit(0),
            Err(wire::Bad::Frame) => exit(2),
        };
        let sent = match kind {
            wire::HELLO => wire::answer(&mut to, wire::OK, &[wire::VERSION, held, landlock]),
            #[cfg(feature = "probe")]
            wire::PROBE => probe::run(&mut to, &body),
            _ => wire::answer(&mut to, wire::UNKNOWN, &[]),
        };
        drop(body);
        if sent.is_err() || to.flush().is_err() {
            exit(2);
        }
    }
}

/// what the sandbox must stop, asked for by tests/sandbox.rs. each call
/// answers only if it was let through
#[cfg(feature = "probe")]
mod probe {
    use super::wire;
    use std::io::{self, Write};

    pub fn run(to: &mut impl Write, body: &[u8]) -> io::Result<()> {
        let n: i64 = unsafe {
            match body.first().copied().unwrap_or(0) {
                1 => libc::open(c"/etc/hostname".as_ptr(), libc::O_RDONLY) as i64,
                2 => libc::socket(libc::AF_INET, libc::SOCK_STREAM, 0) as i64,
                3 => libc::fork() as i64,
                4 => libc::execv(c"/bin/true".as_ptr(), [std::ptr::null()].as_ptr()) as i64,
                5 => libc::write(2, b"x".as_ptr().cast(), 1) as i64,
                6 => libc::mmap(
                    std::ptr::null_mut(),
                    4096,
                    libc::PROT_READ | libc::PROT_EXEC,
                    libc::MAP_PRIVATE | libc::MAP_ANONYMOUS,
                    -1,
                    0,
                ) as i64,
                7 => libc::getpid() as i64,
                8 => libc::read(1, [0u8; 1].as_mut_ptr().cast(), 1) as i64,
                // what a parser does: memory, touched
                9 => {
                    let mut v = vec![0u8; 64 << 20];
                    for i in (0..v.len()).step_by(4096) {
                        v[i] = 1;
                    }
                    v.iter().step_by(4096).map(|b| *b as i64).sum()
                }
                // past the memory ceiling
                10 => vec![1u8; 3 << 30].len() as i64,
                11 => std::env::vars_os().count() as i64,
                12 => panic!("a parser gave up"),
                _ => return wire::answer(to, wire::FAILED, &[]),
            }
        };
        wire::answer(to, wire::OK, &n.to_le_bytes())
    }
}
