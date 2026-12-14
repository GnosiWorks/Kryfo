# Code signing policy

Free code signing provided by [SignPath.io](https://about.signpath.io), certificate by [SignPath Foundation](https://signpath.org).

## what is signed

the Windows app, as a release ships it:

- `kryfo-<version>-windows-x64-setup.exe`, the installer
- `kryfo.exe`
- `halo.dll`, the engine
- `kryfo_signal.dll`, the libsignal shim
- `sqlcipher.dll`
- `kryfo_ktk.dll`, the Kryfo Tree Key library, once a release ships it
- the plugin dlls built from source with the app (`*_plugin.dll`, `flutter_local_notifications_windows.dll`)

the zip of the app folder holds the same signed files as the installer.

## what we do not sign

- `tor\tor.exe` and the files next to it (`openssl.cnf`, the licences) are the Tor Project's own binaries from the Tor expert bundle. they are pinned by sha256 in [packaging/windows/tor-pin.txt](packaging/windows/tor-pin.txt), shipped unmodified, and `halo.dll` refuses to start any other `tor.exe`.
- `flutter_windows.dll` is the Flutter engine as Google ships it, also unmodified.

## how a release is signed

- Windows releases are signed once SignPath approves the project. until then they ship unsigned, with SHA256SUMS signed by our release key.
- only tagged releases are signed, and only builds made in public on GitHub Actions from this repository, by [.github/workflows/windows.yml](.github/workflows/windows.yml). [packaging/windows/CI.md](packaging/windows/CI.md) says what goes into a build and how to compare it with one of your own.
- the workflow hands the built files to SignPath, which checks that they come from that workflow run on GitHub's own runners.
- every signing request is approved by hand before anything is signed.
- there is no local signing. no key is on a developer's computer, and nothing built elsewhere is signed.
- a signature says a file was built here from this source. it does not say the code was reviewed: [THREAT_MODEL.md](THREAT_MODEL.md) says what Kryfo protects against and what it does not.

## team

- committers and reviewers: [GnosiWorks](https://github.com/GnosiWorks)
- approver: [Marios](https://github.com/GnosiWorks)

everyone in these roles uses multi-factor authentication on GitHub and SignPath.

## privacy

Kryfo collects nothing about you and sends nothing about how you use it to us. it connects to Tor and to the relays and services that deliver your messages, and only for that. what each of them can see is in [PRIVACY.md](PRIVACY.md).

## reporting

a signed file that does not match a release, or anything else wrong with signing: [SECURITY.md](SECURITY.md) says how to tell me privately.
