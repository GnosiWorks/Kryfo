# Code signing policy

the Windows app is not signed with a Windows certificate yet, so Windows asks before it runs. each release has `SHA256SUMS-windows`, signed with our release key, to check the files against. this is what we will sign, and how.

## what will be signed

the Windows app, as a release ships it:

- `kryfo-<version>-windows-x64-setup.exe`, the installer
- `kryfo.exe`
- `halo.dll`, the engine
- `kryfo_signal.dll`, the libsignal shim
- `sqlcipher.dll`
- `kryfo_ktk.dll`, the Kryfo Tree Key library, once a release ships it
- the plugin dlls built from source with the app (`*_plugin.dll`, `flutter_local_notifications_windows.dll`)

the zip of the app folder will hold the same signed files as the installer.

## what we will not sign

- `tor\tor.exe` and the files next to it (`openssl.cnf`, the licences) are the Tor Project's own binaries from the Tor expert bundle. they are pinned by sha256 in [packaging/windows/tor-pin.txt](packaging/windows/tor-pin.txt), shipped unmodified, and `halo.dll` refuses to start any other `tor.exe`.
- `flutter_windows.dll` is the Flutter engine as Google ships it, also unmodified.

## how a release will be signed

- only tagged releases, and only builds made in public on GitHub Actions from this repository, by [.github/workflows/windows.yml](.github/workflows/windows.yml). [packaging/windows/CI.md](packaging/windows/CI.md) says what goes into a build and how to compare it with one of your own.
- a person approves each release before anything is signed.
- no local signing. no Windows signing key will be on a developer's computer, and nothing built elsewhere gets signed.
- a signature says a file was built here from this source. it does not say the code was reviewed: [THREAT_MODEL.md](THREAT_MODEL.md) says what Kryfo protects against and what it does not.

## team

- committers and reviewers: [GnosiWorks](https://github.com/GnosiWorks)
- approver: [Marios](https://github.com/GnosiWorks)

everyone in these roles uses multi-factor authentication on GitHub.

## privacy

Kryfo collects nothing about you and sends nothing about how you use it to us. it connects to Tor and to the relays and services that deliver your messages, and only for that. what each of them can see is in [PRIVACY.md](PRIVACY.md).

## reporting

a signed file that does not match a release, or anything else wrong with signing: [SECURITY.md](SECURITY.md) says how to tell us privately.
