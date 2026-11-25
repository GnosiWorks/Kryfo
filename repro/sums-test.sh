#!/bin/sh
# sums.sh on fake release files: repro/sums-test.sh
set -u
here=$(cd "$(dirname "$0")" && pwd)
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
fail=0
ok() { echo "ok   $1"; }
bad() { echo "FAIL $1"; fail=1; }
run() { "$here/sums.sh" "$@" >"$t/log" 2>&1; }

d=$t/out
mkdir "$d"
for a in arm64-v8a armeabi-v7a universal x86_64; do echo "$a" >"$d/app-$a-release.apk"; done
echo src >"$d/libkryfo_signal-0.6.0-source.tar.gz"

run "$d" 0.6.0 && ok "apks only" || bad "apks only"
[ "$(wc -l <"$d/SHA256SUMS")" -eq 5 ] && ok "five lines" || bad "five lines"
[ ! -e "$d/SHA256SUMS-windows" ] && [ ! -e "$d/SHA256SUMS-linux" ] && ok "no windows or linux file" || bad "no windows or linux file"
run --check "$d" 0.6.0 && ok "check passes" || bad "check passes"

echo zip >"$d/kryfo-0.6.0-windows-x64.zip"
run "$d" 0.6.0 && bad "zip without installer" || ok "zip without installer refused"
rm "$d/kryfo-0.6.0-windows-x64.zip"

echo exe >"$d/kryfo-0.6.0-windows-x64-setup.exe"
echo tgz >"$d/kryfo-0.6.0-beta-linux-x64.tar.gz"
run "$d" 0.6.0 && ok "installer without zip" || bad "installer without zip"
[ "$(wc -l <"$d/SHA256SUMS-windows")" -eq 1 ] && ok "windows one line" || bad "windows one line"
grep -q '  kryfo-0.6.0-windows-x64-setup.exe$' "$d/SHA256SUMS-windows" && ok "installer line" || bad "installer line"
run --check "$d" 0.6.0 && ok "check without zip" || bad "check without zip"

echo zip >"$d/kryfo-0.6.0-windows-x64.zip"
run "$d" 0.6.0 && ok "all three" || bad "all three"
[ "$(wc -l <"$d/SHA256SUMS-windows")" -eq 2 ] && ok "windows two lines" || bad "windows two lines"
grep -q '  kryfo-0.6.0-beta-linux-x64.tar.gz$' "$d/SHA256SUMS-linux" && ok "linux line" || bad "linux line"
! grep -q windows "$d/SHA256SUMS" && ! grep -q linux "$d/SHA256SUMS" && ok "apk sums stay apk only" || bad "apk sums stay apk only"
run --check "$d" 0.6.0 && ok "check all three" || bad "check all three"
(cd "$d" && sha256sum --strict -c SHA256SUMS-windows >/dev/null) && ok "sha256sum reads it" || bad "sha256sum reads it"

echo changed >"$d/kryfo-0.6.0-windows-x64.zip"
run --check "$d" 0.6.0 && bad "changed zip passes" || ok "changed zip caught"
echo zip >"$d/kryfo-0.6.0-windows-x64.zip"

echo tgz >"$d/kryfo-0.6.0-linux-x64.tar.gz"
run "$d" 0.6.0 && bad "two linux tarballs" || ok "two linux tarballs refused"
rm "$d/kryfo-0.6.0-linux-x64.tar.gz"

echo rc >"$d/app-arm64-v8a-release-rc.apk"
run "$d" 0.6.0 && bad "candidate file" || ok "candidate file refused"
rm "$d/app-arm64-v8a-release-rc.apk"
run "$d" 0.6.0-rc && bad "candidate version" || ok "candidate version refused"

rm "$d/app-universal-release.apk"
run "$d" 0.6.0 && bad "missing universal" || ok "missing universal refused"
run "$d" 0.6.1 && bad "wrong version" || ok "wrong version refused"

# signed sums: a throwaway key stands in for the pinned one
if command -v openssl >/dev/null && openssl genpkey -algorithm ed25519 -out "$t/k.pem" 2>/dev/null; then
  pub=$(openssl pkey -in "$t/k.pem" -pubout -outform DER | tail -c 32 | openssl base64 -A)
  openssl genpkey -algorithm ed25519 -out "$t/other.pem" 2>/dev/null
  rm -f "$d/kryfo-0.6.0-windows-x64.zip" "$d/kryfo-0.6.0-windows-x64-setup.exe" "$d/kryfo-0.6.0-beta-linux-x64.tar.gz"
  echo apk >"$d/app-universal-release.apk"
  KRYFO_SUMS_PUB=$pub KRYFO_SUMS_KEY=$t/k.pem run "$d" 0.6.0 && ok "signed" || bad "signed"
  [ -s "$d/SHA256SUMS.sig" ] && ok "sig written" || bad "sig written"
  KRYFO_SUMS_PUB=$pub run --check "$d" 0.6.0 && ok "signed check passes" || bad "signed check passes"
  KRYFO_SUMS_PUB=$pub run --check "$d" 0.6.1 && bad "other version passes" || ok "other version refused"
  cp "$d/SHA256SUMS.sig" "$t/sig"
  printf 'AAAA%s' "$(cut -c5- "$t/sig")" >"$d/SHA256SUMS.sig"
  KRYFO_SUMS_PUB=$pub run --check "$d" 0.6.0 && bad "changed sig passes" || ok "changed sig refused"
  cp "$t/sig" "$d/SHA256SUMS.sig"
  cp "$d/SHA256SUMS" "$t/sums"
  sed -i '1d' "$d/SHA256SUMS"
  KRYFO_SUMS_PUB=$pub run --check "$d" 0.6.0 && bad "changed sums pass" || ok "changed sums refused"
  cp "$t/sums" "$d/SHA256SUMS"
  rm "$d/SHA256SUMS.sig"
  KRYFO_SUMS_PUB=$pub run --check "$d" 0.6.0 && bad "unsigned passes with a pin" || ok "unsigned refused with a pin"
  KRYFO_SUMS_PUB=$pub KRYFO_SUMS_KEY=$t/other.pem run "$d" 0.6.0 && bad "other key signs" || ok "other key refused"
  [ ! -e "$d/SHA256SUMS.sig" ] && ok "nothing signed by it" || bad "nothing signed by it"
  HOME=$t KRYFO_SUMS_PUB=$pub KRYFO_SUMS_KEY=$t/k.pem run "$d" 0.6.0 && bad "a key in the home folder signs" || ok "a key in the home folder refused"
  mkdir "$t/repo" && git -C "$t/repo" init -q && cp "$t/k.pem" "$t/repo/k.pem"
  KRYFO_SUMS_PUB=$pub KRYFO_SUMS_KEY=$t/repo/k.pem run "$d" 0.6.0 && bad "a key in a git tree signs" || ok "a key in a git tree refused"
  # make-sums-key.sh: scrypt on the stick, and sums.sh signs with what it made
  mk="$here/../scripts/make-sums-key.sh"
  mkdir "$t/stick"
  KRYFO_SUMS_KEY_PASS=short "$mk" "$t/stick/s.key" >"$t/log" 2>&1 && bad "a short passphrase passes" || ok "a short passphrase refused"
  [ ! -e "$t/stick/s.key" ] && ok "no key from it" || bad "no key from it"
  pass='five words make a passphrase'
  if spub=$(KRYFO_SUMS_KEY_PASS=$pass "$mk" "$t/stick/s.key" 2>"$t/log"); then
    ok "key made"
    grep -q ENCRYPTED "$t/stick/s.key" && ok "key encrypted" || bad "key encrypted"
    openssl asn1parse -in "$t/stick/s.key" 2>/dev/null | grep -q scrypt && ok "key under scrypt" || bad "key under scrypt"
    [ "$(KRYFO_SUMS_KEY_PASS=$pass "$mk" --pubkey "$t/stick/s.key" 2>/dev/null)" = "$spub" ] && ok "--pubkey reads it" || bad "--pubkey reads it"
    KRYFO_SUMS_KEY_PASS=$pass KRYFO_SUMS_PUB=$spub KRYFO_SUMS_KEY=$t/stick/s.key run "$d" 0.6.0 && ok "sums signed with it" || bad "sums signed with it"
    KRYFO_SUMS_PUB=$spub run --check "$d" 0.6.0 && ok "its signature checks" || bad "its signature checks"
    KRYFO_SUMS_KEY_PASS=wrong-passphrase-here KRYFO_SUMS_PUB=$spub KRYFO_SUMS_KEY=$t/stick/s.key run "$d" 0.6.0 && bad "a wrong passphrase signs" || ok "a wrong passphrase refused"
  else
    bad "key made: $(cat "$t/log")"
  fi
  run "$d" 0.6.0 && ok "no key, no pin: sums unsigned" || bad "no key, no pin: sums unsigned"
  KRYFO_SUMS_PUB=$pub run "$d" 0.6.0 && bad "a pin and no key passes" || ok "a pin and no key refused"
  # the sums key the app pins gets a signature the go side reads (engine/sumsig)
  KRYFO_SUMS_PUB=$pub KRYFO_SUMS_KEY=$t/k.pem run "$d" 0.6.0
  { printf 'kryfo-sums-v1\nSHA256SUMS\n0.6.0\n'; cat "$d/SHA256SUMS"; } >"$t/msg"
  openssl base64 -d -A <"$d/SHA256SUMS.sig" >"$t/raw"
  openssl pkey -in "$t/k.pem" -pubout -out "$t/pub.pem"
  openssl pkeyutl -verify -pubin -inkey "$t/pub.pem" -rawin -in "$t/msg" -sigfile "$t/raw" >/dev/null 2>&1 &&
    ok "signature over the documented bytes" || bad "signature over the documented bytes"
else
  echo "skip signed sums: no openssl with ed25519"
fi

exit $fail
