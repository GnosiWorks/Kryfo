// SPDX-License-Identifier: GPL-3.0-or-later
//! what this process gives up before it reads a byte from anyone: on linux
//! new privileges, every descriptor but its two pipes, its environment,
//! new files and processes (rlimits), the file system and the network
//! (landlock, where the kernel has it), and every system call but the few
//! a parser needs (seccomp, which kills on any other). a system with no
//! lock-down written for it gets no helper at all

/// what took hold, said in the hello
pub const NO_NEW_PRIVS: u8 = 1;
pub const SECCOMP: u8 = 2;
pub const LANDLOCK: u8 = 4;
pub const RLIMITS: u8 = 8;
pub const FDS_CLOSED: u8 = 16;

/// the most memory the helper may map, in bytes
#[cfg(target_os = "linux")]
const MOST_MEMORY: u64 = 2 << 30;
/// the most processor time over its whole life, in seconds
#[cfg(target_os = "linux")]
const MOST_CPU: u64 = 600;

#[cfg(not(target_os = "linux"))]
pub fn lock_down() -> Result<(u8, u8), &'static str> {
    Err("no lock-down for this system")
}

/// locks the process down. the bits that took hold and landlock's version,
/// or why it must not run: without seccomp there is no helper
#[cfg(target_os = "linux")]
pub fn lock_down() -> Result<(u8, u8), &'static str> {
    linux::lock_down()
}

#[cfg(target_os = "linux")]
mod linux {
    use super::*;
    use libc::{c_long, c_void, sock_filter, sock_fprog};

    pub fn lock_down() -> Result<(u8, u8), &'static str> {
        let mut held = 0u8;
        unsafe {
            // no core file, no debugger of the same user
            libc::prctl(libc::PR_SET_DUMPABLE, 0, 0, 0, 0);
            if libc::prctl(libc::PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) != 0 {
                return Err("no_new_privs");
            }
            held |= NO_NEW_PRIVS;
            if close_others() {
                held |= FDS_CLOSED;
            }
            libc::clearenv();
            // before the rlimits: landlock needs a descriptor, NOFILE 0 gives none
            let abi = landlock();
            if abi > 0 {
                held |= LANDLOCK;
            }
            if limits() {
                held |= RLIMITS;
            }
            if !seccomp() {
                return Err("seccomp");
            }
            held |= SECCOMP;
            Ok((held, abi))
        }
    }

    // every descriptor but the two pipes, the error stream too
    unsafe fn close_others() -> bool {
        unsafe {
            libc::close(2);
            if libc::syscall(libc::SYS_close_range, 3u32, u32::MAX, 0u32) == 0 {
                return true;
            }
            // a kernel before 5.9: one by one, as far as any could be open
            let mut lim = libc::rlimit { rlim_cur: 0, rlim_max: 0 };
            if libc::getrlimit(libc::RLIMIT_NOFILE, &mut lim) != 0 {
                return false;
            }
            for fd in 3..lim.rlim_cur.min(1 << 20) as i32 {
                libc::close(fd);
            }
            true
        }
    }

    unsafe fn limits() -> bool {
        let set = |what, most: u64| unsafe {
            let lim = libc::rlimit { rlim_cur: most, rlim_max: most };
            libc::setrlimit(what, &lim) == 0
        };
        // no new descriptor, no file growth, no other process or thread,
        // no core, and a ceiling on memory and processor time
        set(libc::RLIMIT_NOFILE, 0)
            & set(libc::RLIMIT_FSIZE, 0)
            & set(libc::RLIMIT_NPROC, 0)
            & set(libc::RLIMIT_CORE, 0)
            & set(libc::RLIMIT_AS, MOST_MEMORY)
            & set(libc::RLIMIT_CPU, MOST_CPU)
    }

    // every file and network right landlock knows is handled and none is
    // given back. its version, 0 when the kernel has none
    unsafe fn landlock() -> u8 {
        #[repr(C)]
        struct Ruleset {
            fs: u64,
            net: u64,
            scoped: u64,
        }
        unsafe {
            let abi = libc::syscall(
                libc::SYS_landlock_create_ruleset,
                std::ptr::null::<c_void>(),
                0usize,
                1u32,
            );
            if abi < 1 {
                return 0;
            }
            let fs = match abi {
                1 => (1u64 << 13) - 1,
                2 => (1u64 << 14) - 1,
                3 | 4 => (1u64 << 15) - 1,
                _ => (1u64 << 16) - 1,
            };
            let rules = Ruleset {
                fs,
                net: if abi >= 4 { 3 } else { 0 },
                scoped: if abi >= 6 { 3 } else { 0 },
            };
            let size: usize = match abi {
                1..=3 => 8,
                4 | 5 => 16,
                _ => 24,
            };
            let fd = libc::syscall(libc::SYS_landlock_create_ruleset, &rules as *const Ruleset, size, 0u32);
            if fd < 0 {
                return 0;
            }
            let on = libc::syscall(libc::SYS_landlock_restrict_self, fd as i32, 0u32) == 0;
            libc::close(fd as i32);
            if on { abi.min(255) as u8 } else { 0 }
        }
    }

    // classic bpf, as seccomp reads it
    const LD: u16 = 0x20; // load a 32-bit word of the call's data
    const JEQ: u16 = 0x15;
    const JGE: u16 = 0x35;
    const JSET: u16 = 0x45;
    const RET: u16 = 0x06;
    const ALLOW: u32 = 0x7fff_0000;
    const KILL_PROCESS: u32 = 0x8000_0000;
    const KILL_THREAD: u32 = 0;

    // where the call's number, machine and arguments sit in that data
    const NR: u32 = 0;
    const ARCH: u32 = 4;
    const fn arg_lo(i: u32) -> u32 {
        16 + 8 * i
    }
    const fn arg_hi(i: u32) -> u32 {
        20 + 8 * i
    }

    #[cfg(target_arch = "x86_64")]
    const THIS_ARCH: u32 = 0xc000_003e;
    #[cfg(target_arch = "aarch64")]
    const THIS_ARCH: u32 = 0xc000_00b7;

    const fn op(code: u16, jt: u8, jf: u8, k: u32) -> sock_filter {
        sock_filter { code, jt, jf, k }
    }

    /// the filter: a short list of calls, some only with the arguments a
    /// parser has any use for, and death for everything else
    pub(super) fn filter(kill: u32) -> Vec<sock_filter> {
        let mut f = vec![
            // another machine's call numbers mean other calls
            op(LD, 0, 0, ARCH),
            op(JEQ, 1, 0, THIS_ARCH),
            op(RET, 0, 0, kill),
            op(LD, 0, 0, NR),
        ];
        // x32 calls on x86_64 carry a high bit and skip the list below
        #[cfg(target_arch = "x86_64")]
        f.extend([op(JGE, 0, 1, 0x4000_0000), op(RET, 0, 0, kill)]);
        #[cfg(not(target_arch = "x86_64"))]
        let _ = JGE;
        // as they are: memory given back or moved, waiting, the clock,
        // random bytes, leaving
        let plain: &[c_long] = &[
            libc::SYS_munmap,
            libc::SYS_mremap,
            libc::SYS_madvise,
            libc::SYS_brk,
            libc::SYS_futex,
            libc::SYS_clock_gettime,
            libc::SYS_getrandom,
            libc::SYS_sigaltstack,
            libc::SYS_rt_sigreturn,
            libc::SYS_restart_syscall,
            libc::SYS_close,
            libc::SYS_exit,
            libc::SYS_exit_group,
        ];
        for nr in plain {
            f.extend([op(JEQ, 0, 1, *nr as u32), op(RET, 0, 0, ALLOW)]);
        }
        // only when an argument is exactly [want]: read on 0, write on 1
        let only = |nr: c_long, arg: u32, want: u32| {
            vec![
                op(JEQ, 0, 6, nr as u32),
                op(LD, 0, 0, arg_hi(arg)),
                op(JEQ, 0, 3, 0),
                op(LD, 0, 0, arg_lo(arg)),
                op(JEQ, 0, 1, want),
                op(RET, 0, 0, ALLOW),
                op(RET, 0, 0, kill),
            ]
        };
        f.extend(only(libc::SYS_read, 0, 0));
        f.extend(only(libc::SYS_write, 0, 1));
        // memory that is never code: no exec, and for a new mapping no file
        f.extend([
            op(JEQ, 0, 6, libc::SYS_mmap as u32),
            op(LD, 0, 0, arg_lo(2)),
            op(JSET, 3, 0, libc::PROT_EXEC as u32),
            op(LD, 0, 0, arg_lo(3)),
            op(JSET, 0, 1, libc::MAP_ANONYMOUS as u32),
            op(RET, 0, 0, ALLOW),
            op(RET, 0, 0, kill),
        ]);
        f.extend([
            op(JEQ, 0, 4, libc::SYS_mprotect as u32),
            op(LD, 0, 0, arg_lo(2)),
            op(JSET, 1, 0, libc::PROT_EXEC as u32),
            op(RET, 0, 0, ALLOW),
            op(RET, 0, 0, kill),
        ]);
        f.push(op(RET, 0, 0, kill));
        f
    }

    unsafe fn seccomp() -> bool {
        // the whole process dies where the kernel can do that (4.14 on),
        // else the thread, which is the only one
        for kill in [KILL_PROCESS, KILL_THREAD] {
            let f = filter(kill);
            let prog = sock_fprog { len: f.len() as u16, filter: f.as_ptr() as *mut sock_filter };
            let on = unsafe {
                libc::prctl(libc::PR_SET_SECCOMP, libc::SECCOMP_MODE_FILTER, &prog as *const sock_fprog)
            };
            if on == 0 {
                return true;
            }
        }
        false
    }

    #[cfg(test)]
    mod tests {
        use super::*;

        // the filter run by hand over one call, as the kernel would
        fn verdict(nr: c_long, arch: u32, args: [u64; 6]) -> u32 {
            let f = filter(KILL_PROCESS);
            let word = |at: u32| -> u32 {
                match at {
                    NR => nr as u32,
                    ARCH => arch,
                    16..=60 => {
                        let a = args[((at - 16) / 8) as usize];
                        if (at - 16) % 8 == 0 { a as u32 } else { (a >> 32) as u32 }
                    }
                    _ => panic!("load at {at}"),
                }
            };
            let (mut pc, mut acc) = (0usize, 0u32);
            loop {
                let i = &f[pc];
                pc += 1;
                let jump = |yes: bool| if yes { i.jt as usize } else { i.jf as usize };
                match i.code {
                    LD => acc = word(i.k),
                    JEQ => pc += jump(acc == i.k),
                    JGE => pc += jump(acc >= i.k),
                    JSET => pc += jump(acc & i.k != 0),
                    RET => return i.k,
                    c => panic!("code {c}"),
                }
            }
        }

        fn ok(nr: c_long, args: [u64; 6]) -> bool {
            verdict(nr, THIS_ARCH, args) == ALLOW
        }

        #[test]
        fn the_pipes_and_memory_and_nothing_else() {
            let none = [0u64; 6];
            assert!(ok(libc::SYS_read, [0, 0, 0, 0, 0, 0]));
            assert!(!ok(libc::SYS_read, [1, 0, 0, 0, 0, 0]));
            assert!(!ok(libc::SYS_read, [3, 0, 0, 0, 0, 0]));
            // a descriptor that only looks like 0 in its low half
            assert!(!ok(libc::SYS_read, [1 << 32, 0, 0, 0, 0, 0]));
            assert!(ok(libc::SYS_write, [1, 0, 0, 0, 0, 0]));
            assert!(!ok(libc::SYS_write, [0, 0, 0, 0, 0, 0]));
            assert!(!ok(libc::SYS_write, [2, 0, 0, 0, 0, 0]));
            assert!(!ok(libc::SYS_write, [1 | 1 << 32, 0, 0, 0, 0, 0]));
            for nr in [libc::SYS_brk, libc::SYS_munmap, libc::SYS_futex, libc::SYS_exit_group] {
                assert!(ok(nr, none));
            }
            let rw = (libc::PROT_READ | libc::PROT_WRITE) as u64;
            let anon = (libc::MAP_PRIVATE | libc::MAP_ANONYMOUS) as u64;
            assert!(ok(libc::SYS_mmap, [0, 4096, rw, anon, u64::MAX, 0]));
            // no code, and no file behind a mapping
            assert!(!ok(libc::SYS_mmap, [0, 4096, rw | libc::PROT_EXEC as u64, anon, u64::MAX, 0]));
            assert!(!ok(libc::SYS_mmap, [0, 4096, rw, libc::MAP_PRIVATE as u64, 0, 0]));
            assert!(ok(libc::SYS_mprotect, [0, 4096, rw, 0, 0, 0]));
            assert!(!ok(libc::SYS_mprotect, [0, 4096, libc::PROT_EXEC as u64, 0, 0, 0]));
            for nr in [
                libc::SYS_openat,
                libc::SYS_socket,
                libc::SYS_connect,
                libc::SYS_execve,
                libc::SYS_clone,
                libc::SYS_ptrace,
                libc::SYS_ioctl,
                libc::SYS_kill,
                libc::SYS_getpid,
                libc::SYS_prctl,
                libc::SYS_seccomp,
                libc::SYS_process_vm_readv,
                libc::SYS_io_uring_setup,
                libc::SYS_memfd_create,
                libc::SYS_bpf,
                libc::SYS_unshare,
            ] {
                assert!(!ok(nr, none), "call {nr}");
            }
            // any number nobody listed, up to past the newest calls
            let listed = (0..600).filter(|nr| ok(*nr, [0, 0, 0, anon, 0, 0])).count()
                + (0..600).filter(|nr| !ok(*nr, [0, 0, 0, anon, 0, 0]) && ok(*nr, [1, 0, 0, 0, 0, 0])).count();
            assert_eq!(listed, 17);
        }

        #[test]
        fn another_machines_calls_die() {
            assert_eq!(verdict(libc::SYS_brk, 0x4000_0003, [0; 6]), KILL_PROCESS);
            #[cfg(target_arch = "x86_64")]
            assert_eq!(verdict(libc::SYS_brk | 0x4000_0000, THIS_ARCH, [0; 6]), KILL_PROCESS);
        }
    }
}
