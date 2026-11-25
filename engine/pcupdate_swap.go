// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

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

// linux: the checked tarball {"tarball","dest","version"} takes the place
// of the folder kryfo runs from (dest), in one rename. "ok", or "error: "
// with here (not linux), notkryfo (dest is not a kryfo folder), notwritable (its parent or
// it cannot be written: the app sends the person to the download page),
// tarball (not the release's shape) or the step that failed. the old
// folder is gone after, and nothing is left beside it on a failure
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
	tmp, err := os.MkdirTemp(parent, "."+filepath.Base(dest)+".update-")
	if err != nil {
		return "error: notwritable"
	}
	defer os.RemoveAll(tmp)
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
		// fresh now holds the old folder, and goes with tmp
		return "ok"
	}
	// no exchange here: two renames, and the old one back on a failure
	old := filepath.Join(tmp, "old")
	if err := os.Rename(dest, old); err != nil {
		return "error: notwritable"
	}
	if err := os.Rename(fresh, dest); err != nil {
		os.Rename(old, dest)
		return "error: swap"
	}
	return "ok"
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
