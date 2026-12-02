// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package main

// kryfo's own app file, sent in a chat: the sender checks it before it
// goes, the receiver again once it is in, and neither takes the other's
// word. and the release's signed sum files, checked against the pinned
// sums key (sumsig) before a downloaded file is kept

import "C"

import (
	"archive/zip"
	"encoding/hex"
	"encoding/json"
	"errors"
	"os"
	"sort"
	"strings"

	"github.com/halo/engine/apkcheck"
	"github.com/halo/engine/sumsig"
)

// {"path","pin"} -> {"ok":true,"version","code","cert","abis"} or
// {"ok":false,"why"}: "request", "gone" or "sig". pin is the sha-256 of
// the cert it must be signed with, in hex
//
//export HaloAppFileCheck
func HaloAppFileCheck(cReq *C.char) *C.char {
	return C.CString(appFileCheck(goStr(cReq)))
}

func appFileCheck(req string) string {
	var r struct {
		Path string `json:"path"`
		Pin  string `json:"pin"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil || r.Path == "" {
		return jsonStr(map[string]any{"ok": false, "why": "request"})
	}
	pin, err := hex.DecodeString(r.Pin)
	if err != nil || len(pin) != 32 {
		return jsonStr(map[string]any{"ok": false, "why": "request"})
	}
	info, err := apkcheck.Check(r.Path, pin, "app.kryfo", "")
	if err != nil {
		why := "sig"
		if errors.Is(err, os.ErrNotExist) {
			why = "gone"
		}
		return jsonStr(map[string]any{"ok": false, "why": why})
	}
	return jsonStr(map[string]any{
		"ok":      true,
		"version": info.VersionName,
		"code":    info.VersionCode,
		"cert":    info.Cert,
		"abis":    appFileAbis(r.Path),
	})
}

// the abis the file carries libraries for, from its zip directory
func appFileAbis(path string) []string {
	z, err := zip.OpenReader(path)
	if err != nil {
		return []string{}
	}
	defer z.Close()
	seen := map[string]bool{}
	for _, f := range z.File {
		rest, ok := strings.CutPrefix(f.Name, "lib/")
		if !ok {
			continue
		}
		abi, _, ok := strings.Cut(rest, "/")
		if ok && abi != "" && len(seen) < 8 {
			seen[abi] = true
		}
	}
	out := make([]string, 0, len(seen))
	for a := range seen {
		out = append(out, a)
	}
	sort.Strings(out)
	return out
}

// {"name","version","sums","sig","file","path"}: sums and sig are paths
// of the fetched sums file and its .sig, file the name its line has,
// path the downloaded file. "ok", or "error: " and why
//
//export HaloSumsCheck
func HaloSumsCheck(cReq *C.char) *C.char {
	return C.CString(sumsCheck(goStr(cReq), sumsig.Pinned()))
}

func sumsCheck(req string, pub []byte) string {
	var r struct {
		Name    string `json:"name"`
		Version string `json:"version"`
		Sums    string `json:"sums"`
		Sig     string `json:"sig"`
		File    string `json:"file"`
		Path    string `json:"path"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil || r.Sums == "" || r.Sig == "" || r.Path == "" {
		return "error: request"
	}
	sums, err := readCapped(r.Sums, sumsig.MaxSums)
	if err != nil {
		return "error: sums"
	}
	sig, err := readCapped(r.Sig, sumsig.MaxSig)
	if err != nil {
		return "error: sig"
	}
	list, err := sumsig.Open(pub, r.Name, r.Version, sums, sig)
	switch {
	case errors.Is(err, sumsig.ErrNoKey):
		return "error: nokey"
	case err != nil:
		return "error: sig"
	}
	if err := sumsig.Match(list, r.File, r.Path); err != nil {
		if errors.Is(err, os.ErrNotExist) {
			return "error: gone"
		}
		return "error: hash"
	}
	return "ok"
}

// the file at path whole, refused past most bytes
func readCapped(path string, most int64) ([]byte, error) {
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	st, err := f.Stat()
	if err != nil || !st.Mode().IsRegular() || st.Size() > most {
		return nil, errors.New("too big")
	}
	b := make([]byte, st.Size())
	if _, err := f.ReadAt(b, 0); err != nil && st.Size() > 0 {
		return nil, err
	}
	return b, nil
}
