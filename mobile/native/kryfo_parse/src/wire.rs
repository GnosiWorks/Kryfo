// SPDX-License-Identifier: GPL-3.0-or-later
//! the frames on the two pipes. a request is a u32 length (little endian),
//! then that many bytes: a kind and its body. an answer is the same with a
//! status in place of the kind. one request, one answer, in turn

use std::io::{self, Read, Write};

/// the framing's version, said in the hello
pub const VERSION: u8 = 1;

/// the most a request may hold: a file's bytes go in whole
pub const MOST_REQUEST: usize = 64 << 20;
/// the most an answer may hold: one page's pixels
pub const MOST_ANSWER: usize = 32 << 20;

/// kinds
pub const HELLO: u8 = 0;
#[cfg(feature = "probe")]
pub const PROBE: u8 = 0xf0;

/// statuses. none is 0, so an empty answer is never a yes
pub const OK: u8 = 1;
pub const UNKNOWN: u8 = 2;
#[cfg_attr(not(feature = "probe"), allow(dead_code))]
pub const FAILED: u8 = 3;

/// what a pipe that broke the framing gets
#[derive(Debug, PartialEq)]
pub enum Bad {
    /// the other end closed between frames: the clean way out
    Closed,
    /// a length of 0 or past the limit, or a frame cut short
    Frame,
}

/// the next request: its kind and body
pub fn request(from: &mut impl Read) -> Result<(u8, Vec<u8>), Bad> {
    let mut len = [0u8; 4];
    let mut got = 0;
    while got < 4 {
        match from.read(&mut len[got..]) {
            Ok(0) if got == 0 => return Err(Bad::Closed),
            Ok(0) => return Err(Bad::Frame),
            Ok(n) => got += n,
            Err(e) if e.kind() == io::ErrorKind::Interrupted => {}
            Err(_) => return Err(Bad::Frame),
        }
    }
    let len = u32::from_le_bytes(len) as usize;
    // the length is checked before a byte is set aside for it
    if len == 0 || len > MOST_REQUEST + 1 {
        return Err(Bad::Frame);
    }
    let mut kind = [0u8; 1];
    from.read_exact(&mut kind).map_err(|_| Bad::Frame)?;
    let mut body = vec![0u8; len - 1];
    from.read_exact(&mut body).map_err(|_| Bad::Frame)?;
    Ok((kind[0], body))
}

/// one answer
pub fn answer(to: &mut impl Write, status: u8, body: &[u8]) -> io::Result<()> {
    if body.len() > MOST_ANSWER {
        return Err(io::Error::other("answer too big"));
    }
    to.write_all(&(body.len() as u32 + 1).to_le_bytes())?;
    to.write_all(&[status])?;
    to.write_all(body)?;
    to.flush()
}

#[cfg(test)]
mod tests {
    use super::*;

    fn frame(len: u32, rest: &[u8]) -> Vec<u8> {
        let mut f = len.to_le_bytes().to_vec();
        f.extend_from_slice(rest);
        f
    }

    #[test]
    fn a_request_is_a_kind_and_its_body() {
        let mut two = frame(4, &[9, 1, 2, 3]);
        two.extend(frame(1, &[HELLO]));
        let mut from = &two[..];
        assert_eq!(request(&mut from), Ok((9, vec![1, 2, 3])));
        assert_eq!(request(&mut from), Ok((HELLO, vec![])));
        assert_eq!(request(&mut from), Err(Bad::Closed));
    }

    #[test]
    fn a_broken_frame_is_refused() {
        assert_eq!(request(&mut &frame(0, &[])[..]), Err(Bad::Frame));
        assert_eq!(request(&mut &[1u8, 0][..]), Err(Bad::Frame));
        assert_eq!(request(&mut &frame(3, &[1, 2])[..]), Err(Bad::Frame));
        assert_eq!(request(&mut &frame(1, &[])[..]), Err(Bad::Frame));
        // a length past the limit is refused before its bytes are read:
        // nothing follows it here, and nothing is set aside for it
        let over = (MOST_REQUEST + 2) as u32;
        assert_eq!(request(&mut &frame(over, &[1])[..]), Err(Bad::Frame));
        assert_eq!(request(&mut &frame(u32::MAX, &[1])[..]), Err(Bad::Frame));
    }

    #[test]
    fn an_answer_is_a_status_and_its_body() {
        let mut out = Vec::new();
        answer(&mut out, OK, &[7, 8]).unwrap();
        assert_eq!(out, frame(3, &[OK, 7, 8]));
        out.clear();
        answer(&mut out, UNKNOWN, &[]).unwrap();
        assert_eq!(out, frame(1, &[UNKNOWN]));
        assert!(answer(&mut Vec::new(), OK, &vec![0; MOST_ANSWER + 1]).is_err());
        assert!(OK != 0 && UNKNOWN != 0 && FAILED != 0);
    }
}
