// SPDX-License-Identifier: GPL-3.0-or-later
//! the helper as the app will run it: its two pipes, nothing else. it says
//! what holds it, keeps answering, ends cleanly, and is killed by the
//! kernel on any call a parser has no use for (the probes, built only for
//! this test: cargo test --features probe)
#![cfg(target_os = "linux")]

use std::fs;
use std::io::{Read, Write};
use std::process::{Child, ChildStdin, ChildStdout, Command, Stdio};

const OK: u8 = 1;
const UNKNOWN: u8 = 2;

struct Helper {
    child: Child,
    to: Option<ChildStdin>,
    from: ChildStdout,
}

fn start() -> Helper {
    let mut child = Command::new(env!("CARGO_BIN_EXE_kryfo-parse"))
        .env_clear()
        .env("SECRET_OF_THE_APP", "1")
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::null())
        .spawn()
        .unwrap();
    let to = child.stdin.take();
    let from = child.stdout.take().unwrap();
    Helper { child, to, from }
}

impl Helper {
    fn send(&mut self, kind: u8, body: &[u8]) {
        let to = self.to.as_mut().unwrap();
        to.write_all(&(body.len() as u32 + 1).to_le_bytes()).unwrap();
        to.write_all(&[kind]).unwrap();
        to.write_all(body).unwrap();
        to.flush().unwrap();
    }

    // the answer, or None when the helper is gone
    fn answer(&mut self) -> Option<(u8, Vec<u8>)> {
        let mut len = [0u8; 4];
        self.from.read_exact(&mut len).ok()?;
        let mut all = vec![0u8; u32::from_le_bytes(len) as usize];
        self.from.read_exact(&mut all).ok()?;
        Some((all[0], all[1..].to_vec()))
    }

    fn ask(&mut self, kind: u8, body: &[u8]) -> Option<(u8, Vec<u8>)> {
        self.send(kind, body);
        self.answer()
    }

    fn status_line(&self, name: &str) -> String {
        let all = fs::read_to_string(format!("/proc/{}/status", self.child.id())).unwrap();
        let line = all.lines().find(|l| l.starts_with(name)).unwrap_or("");
        line.split_whitespace().nth(1).unwrap_or("").to_string()
    }

    fn end(mut self) -> std::process::ExitStatus {
        drop(self.to.take());
        self.child.wait().unwrap()
    }
}

fn landlock_here() -> bool {
    unsafe { libc::syscall(libc::SYS_landlock_create_ruleset, 0usize, 0usize, 1u32) >= 1 }
}

#[test]
fn it_says_what_holds_it_and_the_kernel_agrees() {
    let mut h = start();
    let (status, body) = h.ask(0, &[]).unwrap();
    assert_eq!(status, OK);
    assert_eq!(body[0], 1, "framing version");
    let held = body[1];
    // no new privileges, seccomp, the limits, the descriptors
    assert_eq!(held & 27, 27, "held {held:#b}");
    assert_eq!(held & 4 != 0, landlock_here());
    assert_eq!(body[2] > 0, landlock_here());
    // as the kernel tells it from outside
    assert_eq!(h.status_line("NoNewPrivs:"), "1");
    assert_eq!(h.status_line("Seccomp:"), "2");
    // it goes on answering, one request after another
    assert_eq!(h.ask(0x7e, &[1, 2, 3]).unwrap(), (UNKNOWN, vec![]));
    assert_eq!(h.ask(0, &[]).unwrap().0, OK);
    // and leaves when the app closes its pipe
    assert_eq!(h.end().code(), Some(0));
}

// landlock_create_ruleset hands back a descriptor, so after RLIMIT_NOFILE 0
// it always fails: on a kernel without landlock the test above cannot see that
#[test]
fn landlock_comes_before_the_descriptor_limit() {
    let src = include_str!("../src/sandbox.rs");
    let body = &src[src.find("pub fn lock_down() -> Result<(u8, u8), &'static str> {\n        let mut held").unwrap()..];
    let ll = body.find("landlock();").unwrap();
    let lim = body.find("limits()").unwrap();
    assert!(ll < lim, "landlock() must run before limits()");
}

#[test]
fn a_descriptor_it_inherited_is_closed() {
    use std::os::fd::{AsRawFd, FromRawFd};
    use std::os::unix::process::CommandExt;
    let mut ends = [0i32; 2];
    assert_eq!(unsafe { libc::pipe(ends.as_mut_ptr()) }, 0);
    let (read, write) = (ends[0], ends[1]);
    let mut cmd = Command::new(env!("CARGO_BIN_EXE_kryfo-parse"));
    cmd.env_clear().stdin(Stdio::piped()).stdout(Stdio::piped()).stderr(Stdio::null());
    // the write end rides into the helper as descriptor 9, as a leaked
    // database or key file handle would
    unsafe {
        cmd.pre_exec(move || {
            if libc::dup2(write, 9) < 0 {
                return Err(std::io::Error::last_os_error());
            }
            Ok(())
        });
    }
    let mut child = cmd.spawn().unwrap();
    unsafe { libc::close(write) };
    let mut to = child.stdin.take().unwrap();
    let mut from = child.stdout.take().unwrap();
    to.write_all(&[1, 0, 0, 0, 0]).unwrap();
    let mut hello = [0u8; 8];
    from.read_exact(&mut hello).unwrap();
    assert_eq!(hello[4], OK);
    // the helper is alive and locked down, and holds no copy of the pipe:
    // its only writer left, so a read ends at once instead of waiting
    let mut ours = unsafe { fs::File::from_raw_fd(read) };
    let mut fds = [libc::pollfd { fd: ours.as_raw_fd(), events: libc::POLLIN, revents: 0 }];
    assert_eq!(unsafe { libc::poll(fds.as_mut_ptr(), 1, 5000) }, 1, "still held open");
    assert_eq!(ours.read(&mut [0u8; 1]).unwrap(), 0);
    drop(to);
    assert_eq!(child.wait().unwrap().code(), Some(0));
}

#[test]
fn a_broken_frame_ends_it() {
    for bad in [&[0u8, 0, 0, 0][..], &[0xff, 0xff, 0xff, 0xff, 1], &[5, 0, 0, 0, 0, 1]] {
        let mut h = start();
        h.to.as_mut().unwrap().write_all(bad).unwrap();
        assert!(h.end().code() == Some(2), "{bad:?}");
    }
}

#[cfg(feature = "probe")]
mod probes {
    use super::*;
    use std::os::unix::process::ExitStatusExt;

    const PROBE: u8 = 0xf0;

    #[test]
    fn calls_a_parser_has_no_use_for_kill_it() {
        // open a file, a socket, fork, exec, write to the error stream,
        // map code, ask who it is, read from its own output
        for what in 1u8..=8 {
            let mut h = start();
            assert_eq!(h.ask(0, &[]).unwrap().0, OK);
            assert_eq!(h.ask(PROBE, &[what]), None, "probe {what} answered");
            let status = h.end();
            assert_eq!(status.signal(), Some(libc::SIGSYS), "probe {what}: {status:?}");
        }
    }

    #[test]
    fn memory_a_parser_needs_is_there_up_to_the_ceiling() {
        let mut h = start();
        let (status, body) = h.ask(PROBE, &[9]).unwrap();
        assert_eq!(status, OK);
        assert_eq!(i64::from_le_bytes(body.try_into().unwrap()), (64 << 20) / 4096);
        // still answering after it
        assert_eq!(h.ask(0, &[]).unwrap().0, OK);
        // three gigabytes is past the ceiling: the helper dies, alone
        assert_eq!(h.ask(PROBE, &[10]), None);
        assert!(!h.end().success());
    }

    #[test]
    fn nothing_of_the_apps_environment_is_left() {
        let mut h = start();
        let (status, body) = h.ask(PROBE, &[11]).unwrap();
        assert_eq!(status, OK);
        assert_eq!(i64::from_le_bytes(body.try_into().unwrap()), 0);
        assert_eq!(h.end().code(), Some(0));
    }

    #[test]
    fn a_parser_that_gives_up_takes_only_the_helper() {
        let mut h = start();
        assert_eq!(h.ask(PROBE, &[12]), None);
        assert!(!h.end().success());
    }
}
