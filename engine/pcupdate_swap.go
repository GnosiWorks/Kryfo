// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play && !android

package main

// linux's update step: the checked tarball takes the place of the folder
// kryfo runs from, in one rename

import "C"

import (
	"archive/tar"
	"compress/gzip"
	"encoding/json"
	"errors"
	"io"
	"os"
	"path"
	"path/filepath"
	"strings"
)

// what a release tarball may unpack to at most
var pcUpdateTarballMax int64 = 600 << 20

// tests stand their own in
var (
	pcExchange = pcExchangeSys
	pcRename   = os.Rename
)

// the mark in the old folder kept beside the new one: "new <version>" from
// the swap, "tried <version>" once the new run has begun. the app's start
// reads it (pc_update.dart)
const pcMark = ".kryfo-update"

// where the old folder waits until the new one has started cleanly
func pcPrevious(dest string) string {
	return filepath.Join(filepath.Dir(dest), "."+filepath.Base(dest)+".previous")
}

// linux: the checked tarball {"tarball","dest","version"} takes the place
// of the folder kryfo runs from (dest), in one rename. "ok", or "error: "
// with here (not linux), notkryfo (dest is not a kryfo folder), notwritable (its parent or
// it cannot be written: the app sends the person to the download page),
// tarball (not the release's shape) or the step that failed. the old
// folder stays beside it (pcPrevious, marked "new <version>") until the new
// run has started; HaloPcUpdateBack puts it back. on a failure before the
// swap nothing is left beside it
//
//export HaloPcUpdateSwap
func HaloPcUpdateSwap(cReq *C.char) *C.char {
	return C.CString(pcUpdateSwap(goStr(cReq)))
}

func pcUpdateSwap(req string) string {
	if pcUpdateOS != "linux" {
		return "error: here"
	}
	var r struct {
		Tarball string `json:"tarball"`
		Dest    string `json:"dest"`
		Version string `json:"version"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil || r.Tarball == "" || !filepath.IsAbs(r.Dest) || !shareVersionRe.MatchString(r.Version) {
		return "error: bad request"
	}
	dest := filepath.Clean(r.Dest)
	if !pcIsKryfo(dest) {
		return "error: notkryfo"
	}
	parent := filepath.Dir(dest)
	if !pcWritable(parent) || !pcWritable(dest) {
		return "error: notwritable"
	}
	prev := pcPrevious(dest)
	// an earlier update's old folder, its new run long settled
	if err := os.RemoveAll(prev); err != nil {
		return "error: notwritable"
	}
	tmp, err := os.MkdirTemp(parent, "."+filepath.Base(dest)+".update-")
	if err != nil {
		return "error: notwritable"
	}
	// tmp holds the new copy, and the old one only when nothing else can
	keep := false
	defer func() {
		if !keep {
			os.RemoveAll(tmp)
		}
	}()
	top, err := pcUntar(r.Tarball, tmp, r.Version)
	if err != nil {
		return "error: tarball"
	}
	fresh := filepath.Join(tmp, top)
	if !pcIsKryfo(fresh) {
		return "error: tarball"
	}
	// what the bundle has beside the app stays out of it, as install.sh
	// leaves it out
	for _, e := range []string{"install.sh", "app.kryfo.Kryfo.desktop", "LICENSE"} {
		os.Remove(filepath.Join(fresh, e))
	}
	if err := os.Mkdir(filepath.Join(fresh, "share"), 0o755); err != nil {
		return "error: share"
	}
	if err := pcCopy(r.Tarball, filepath.Join(fresh, "share", filepath.Base(r.Tarball))); err != nil {
		return "error: share"
	}
	if err := pcExchange(fresh, dest); err == nil {
		// fresh now holds the old folder: it waits beside the new one
		if err := pcRename(fresh, prev); err != nil {
			// no place for it: the old folder back, the new one goes with tmp
			if pcExchange(fresh, dest) == nil {
				return "error: swap"
			}
			// dest runs the new version, tmp keeps the old: both stay
			keep = true
			return "error: swap"
		}
	} else {
		// no exchange here: two renames. the old folder goes straight to
		// prev, so tmp never holds the only copy
		if err := pcRename(dest, prev); err != nil {
			return "error: notwritable"
		}
		if err := pcRename(fresh, dest); err != nil {
			pcRename(prev, dest)
			return "error: swap"
		}
	}
	// without the mark the new run takes prev for a settled leftover
	os.WriteFile(filepath.Join(prev, pcMark), []byte("new "+r.Version+"\n"), 0o600)
	pcSyncDir(parent)
	return "ok"
}

// the new version did not start: the old folder {"dest"} back in its place
// and the new one gone. "ok", or "error: " with bad request, noprevious
// (nothing kept beside it) or swap
//
//export HaloPcUpdateBack
func HaloPcUpdateBack(cReq *C.char) *C.char {
	return C.CString(pcUpdateBack(goStr(cReq)))
}

func pcUpdateBack(req string) string {
	if pcUpdateOS != "linux" {
		return "error: here"
	}
	var r struct {
		Dest string `json:"dest"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil || !filepath.IsAbs(r.Dest) {
		return "error: bad request"
	}
	dest := filepath.Clean(r.Dest)
	prev := pcPrevious(dest)
	if !pcIsKryfo(prev) {
		return "error: noprevious"
	}
	parent := filepath.Dir(dest)
	if err := pcExchange(prev, dest); err != nil {
		tmp, err := os.MkdirTemp(parent, "."+filepath.Base(dest)+".back-")
		if err != nil {
			return "error: swap"
		}
		failed := filepath.Join(tmp, "failed")
		if err := pcRename(dest, failed); err != nil {
			os.Remove(tmp)
			return "error: swap"
		}
		if err := pcRename(prev, dest); err != nil {
			if pcRename(failed, dest) == nil {
				os.Remove(tmp)
			}
			return "error: swap"
		}
		os.RemoveAll(tmp)
	} else {
		// prev now holds the version that did not start
		os.RemoveAll(prev)
	}
	os.Remove(filepath.Join(dest, pcMark))
	pcSyncDir(parent)
	return "ok"
}

// a rename in dir made to last a power cut. best effort
func pcSyncDir(dir string) {
	if d, err := os.Open(dir); err == nil {
		d.Sync()
		d.Close()
	}
}

// a folder kryfo runs from: its program, lib and data
func pcIsKryfo(dir string) bool {
	st, err := os.Stat(filepath.Join(dir, "kryfo"))
	if err != nil || !st.Mode().IsRegular() {
		return false
	}
	for _, d := range []string{"lib", "data"} {
		if st, err := os.Stat(filepath.Join(dir, d)); err != nil || !st.IsDir() {
			return false
		}
	}
	return true
}

func pcWritable(dir string) bool {
	f, err := os.CreateTemp(dir, ".kryfo-w-")
	if err != nil {
		return false
	}
	f.Close()
	os.Remove(f.Name())
	return true
}

func pcCopy(from, to string) error {
	in, err := os.Open(from)
	if err != nil {
		return err
	}
	defer in.Close()
	out, err := os.OpenFile(to, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o644)
	if err != nil {
		return err
	}
	if _, err := io.Copy(out, in); err != nil {
		out.Close()
		return err
	}
	return out.Close()
}

// unpacks the release tarball into dir: one top folder named for this
// version, plain files and folders only, nothing outside it. the top
// folder's name, or an error
func pcUntar(tarball, dir, version string) (string, error) {
	f, err := os.Open(tarball)
	if err != nil {
		return "", err
	}
	defer f.Close()
	gz, err := gzip.NewReader(f)
	if err != nil {
		return "", err
	}
	tops := map[string]bool{
		"kryfo-" + version + "-linux-x64":      true,
		"kryfo-" + version + "-beta-linux-x64": true,
	}
	tr := tar.NewReader(gz)
	top := ""
	var total int64
	for {
		h, err := tr.Next()
		if err == io.EOF {
			break
		}
		if err != nil {
			return "", err
		}
		name := h.Name
		if strings.HasPrefix(name, "/") || strings.Contains(name, "\\") {
			return "", errors.New("absolute")
		}
		clean := path.Clean(name)
		if clean == ".." || strings.HasPrefix(clean, "../") || strings.Contains(clean, "/../") {
			return "", errors.New("outside")
		}
		first, _, _ := strings.Cut(clean, "/")
		if !tops[first] || (top != "" && first != top) {
			return "", errors.New("top folder")
		}
		top = first
		to := filepath.Join(dir, filepath.FromSlash(clean))
		switch h.Typeflag {
		case tar.TypeDir:
			if err := os.MkdirAll(to, 0o755); err != nil {
				return "", err
			}
		case tar.TypeReg:
			total += h.Size
			if h.Size < 0 || total > pcUpdateTarballMax {
				return "", errors.New("too big")
			}
			if err := os.MkdirAll(filepath.Dir(to), 0o755); err != nil {
				return "", err
			}
			mode := os.FileMode(0o644)
			if h.Mode&0o111 != 0 {
				mode = 0o755
			}
			out, err := os.OpenFile(to, os.O_WRONLY|os.O_CREATE|os.O_EXCL, mode)
			if err != nil {
				return "", err
			}
			_, err = io.CopyN(out, tr, h.Size)
			if cerr := out.Close(); err == nil {
				err = cerr
			}
			if err != nil {
				return "", err
			}
		default:
			// links and devices are no part of a release
			return "", errors.New("not a plain file")
		}
	}
	if top == "" {
		return "", errors.New("empty")
	}
	return top, nil
}
