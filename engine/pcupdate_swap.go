// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play && !android && !ios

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
	"time"
)

// what a release tarball may unpack to at most
var pcUpdateTarballMax int64 = 600 << 20

// tests stand their own in
var (
	pcExchange  = pcExchangeSys
	pcRename    = os.Rename
	pcWriteMark = pcWriteMarkSys
	pcLockWait  = 5 * time.Second
)

// the mark in the old folder kept beside the new one: "new <version>" from
// the swap, "tried <version>" once the new run has begun. the app's start
// reads it (pc_update.dart)
const pcMark = ".kryfo-update"

// where the old folder waits until the new one has started cleanly
func pcPrevious(dest string) string {
	return filepath.Join(filepath.Dir(dest), "."+filepath.Base(dest)+".previous")
}

// the mark written to the disk for good, before anything relies on it
func pcWriteMarkSys(dir, word string) error {
	f, err := os.OpenFile(filepath.Join(dir, pcMark), os.O_WRONLY|os.O_CREATE|os.O_TRUNC, 0o600)
	if err != nil {
		return err
	}
	if _, err := f.WriteString(word + "\n"); err != nil {
		f.Close()
		return err
	}
	if err := f.Sync(); err != nil {
		f.Close()
		return err
	}
	return f.Close()
}

// whether dir's mark says an update waits there to settle
func pcMarkLive(dir string) bool {
	b, err := os.ReadFile(filepath.Join(dir, pcMark))
	if err != nil {
		return false
	}
	w := strings.TrimSpace(string(b))
	return strings.HasPrefix(w, "new ") || strings.HasPrefix(w, "tried ")
}

// one swap, back or settle at a time on dest's parent, from any process
// or copy of kryfo: the lock is the parent folder's own. a moment's wait
func pcLockFolder(dest string) (func(), error) {
	until := time.Now().Add(pcLockWait)
	for {
		unlock, err := pcFlockSys(filepath.Dir(dest))
		if err == nil {
			return unlock, nil
		}
		if time.Now().After(until) {
			return nil, err
		}
		time.Sleep(50 * time.Millisecond)
	}
}

// a rename that may fail once (a busy disk) is tried again
func pcRenameTwice(a, b string) error {
	if pcRename(a, b) == nil {
		return nil
	}
	return pcRename(a, b)
}

// what a swap or a back cut short left beside dest (a power cut between
// two steps): only kryfo's own temporary folders, the lock held
func pcSweep(dest string) {
	base := "." + filepath.Base(dest)
	for _, pat := range []string{base + ".update-*", base + ".back-*"} {
		left, _ := filepath.Glob(filepath.Join(filepath.Dir(dest), pat))
		for _, l := range left {
			os.RemoveAll(l)
		}
	}
}

// linux: the checked tarball {"tarball","dest","version"} takes the place
// of the folder kryfo runs from (dest), in one rename. "ok", or "error: "
// with here (not linux), notkryfo (dest is not a kryfo folder), notwritable (its parent or
// it cannot be written: the app sends the person to the download page),
// tarball (not the release's shape), busy (another swap on it), swap (an
// update still waits to settle, or a step failed: dest is as it was) or
// swapback (dest could not be put back: the old folder is at pcPrevious,
// the app sends the person to the download page). the old folder stays
// beside it (pcPrevious, marked "new <version>") until the new run has
// started; HaloPcUpdateBack puts it back. on a failure before the swap
// nothing is left beside it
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
	unlock, err := pcLockFolder(dest)
	if err != nil {
		return "error: busy"
	}
	defer unlock()
	prev := pcPrevious(dest)
	// an update not settled yet: its old folder is the only way back
	if pcMarkLive(prev) {
		return "error: swap"
	}
	// an earlier update's old folder, its new run settled
	if err := os.RemoveAll(prev); err != nil {
		return "error: notwritable"
	}
	pcSweep(dest)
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
	word := "new " + r.Version
	if err := pcExchange(fresh, dest); err == nil {
		// fresh now holds the old folder: marked first, so no cut can
		// leave it beside the new one as a leftover
		if err := pcWriteMark(fresh, word); err != nil {
			os.Remove(filepath.Join(fresh, pcMark))
			if pcExchange(fresh, dest) == nil {
				return "error: swap"
			}
			// dest runs the new copy; the old one waits at prev unmarked
			// (no rollback), out of the temporary folder a sweep takes
			if pcRename(fresh, prev) != nil {
				keep = true
			}
			return "error: swapback"
		}
		if err := pcRename(fresh, prev); err != nil {
			// no place for it: the old folder back, the new one goes with tmp
			if pcExchange(fresh, dest) == nil {
				os.Remove(filepath.Join(dest, pcMark))
				return "error: swap"
			}
			// dest runs the new version, tmp keeps the old: both stay
			keep = true
			return "error: swap"
		}
	} else {
		// no exchange here: two renames. the old folder is marked where it
		// is and goes straight to prev, so tmp never holds the only copy
		if err := pcWriteMark(dest, word); err != nil {
			os.Remove(filepath.Join(dest, pcMark))
			return "error: swap"
		}
		if err := pcRename(dest, prev); err != nil {
			os.Remove(filepath.Join(dest, pcMark))
			return "error: notwritable"
		}
		if err := pcRename(fresh, dest); err != nil {
			if pcRenameTwice(prev, dest) != nil {
				// the app's folder is missing: its copy waits at prev
				return "error: swapback"
			}
			os.Remove(filepath.Join(dest, pcMark))
			return "error: swap"
		}
	}
	pcSyncDir(parent)
	return "ok"
}

// the new version did not start: the old folder {"dest"} back in its place
// and the new one gone. "ok", or "error: " with bad request, noprevious
// (nothing kept beside it), busy or swap
//
//export HaloPcUpdateBack
func HaloPcUpdateBack(cReq *C.char) *C.char {
	return C.CString(pcUpdateBack(goStr(cReq)))
}

func pcUpdateBack(req string) string {
	dest, bad := pcDestOf(req)
	if bad != "" {
		return bad
	}
	unlock, err := pcLockFolder(dest)
	if err != nil {
		return "error: busy"
	}
	defer unlock()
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
			if pcRenameTwice(failed, dest) == nil {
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

// the new version started cleanly: the old folder beside {"dest"} goes,
// its mark first, so a delete cut short leaves a leftover, never a half
// folder a start would put back. "ok" or "error: " with bad request, busy
// or mark
//
//export HaloPcUpdateSettle
func HaloPcUpdateSettle(cReq *C.char) *C.char {
	return C.CString(pcUpdateSettle(goStr(cReq)))
}

func pcUpdateSettle(req string) string {
	dest, bad := pcDestOf(req)
	if bad != "" {
		return bad
	}
	unlock, err := pcLockFolder(dest)
	if err != nil {
		return "error: busy"
	}
	defer unlock()
	prev := pcPrevious(dest)
	if err := os.Remove(filepath.Join(prev, pcMark)); err != nil && !os.IsNotExist(err) {
		return "error: mark"
	}
	pcSyncDir(prev)
	os.RemoveAll(prev)
	pcSweep(dest)
	return "ok"
}

// a back's or a settle's {"dest"}, on linux only
func pcDestOf(req string) (string, string) {
	if pcUpdateOS != "linux" {
		return "", "error: here"
	}
	var r struct {
		Dest string `json:"dest"`
	}
	if err := json.Unmarshal([]byte(req), &r); err != nil || !filepath.IsAbs(r.Dest) {
		return "", "error: bad request"
	}
	return filepath.Clean(r.Dest), ""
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
