// SPDX-License-Identifier: GPL-3.0-or-later
//go:build !play

package apkcheck

import (
	"archive/zip"
	"encoding/binary"
	"io"
	"unicode/utf16"
)

const maxManifest = 1 << 20

type manifest struct {
	pkg         string
	versionName string
	versionCode int64
}

// the package, version name and code from the compiled manifest, read only
// after the signature passed
func readManifest(r io.ReaderAt, size int64) (manifest, error) {
	zr, err := zip.NewReader(r, size)
	if err != nil {
		return manifest{}, ErrManifest
	}
	for _, f := range zr.File {
		if f.Name != "AndroidManifest.xml" {
			continue
		}
		if f.UncompressedSize64 > maxManifest {
			return manifest{}, ErrManifest
		}
		rc, err := f.Open()
		if err != nil {
			return manifest{}, ErrManifest
		}
		b, err := io.ReadAll(io.LimitReader(rc, maxManifest+1))
		rc.Close()
		if err != nil || len(b) > maxManifest {
			return manifest{}, ErrManifest
		}
		return parseManifest(b)
	}
	return manifest{}, ErrManifest
}

const (
	resVersionCode = 0x0101021b
	resVersionName = 0x0101021c
)

// parseManifest reads the <manifest> element's attributes from android's
// binary xml
func parseManifest(b []byte) (manifest, error) {
	var m manifest
	le := binary.LittleEndian
	if len(b) < 8 || le.Uint16(b) != 0x0003 {
		return m, ErrManifest
	}
	var pool []string
	var resIDs []uint32
	off := int(le.Uint16(b[2:]))
	for off+8 <= len(b) {
		typ := le.Uint16(b[off:])
		hsz := int(le.Uint16(b[off+2:]))
		sz := int(le.Uint32(b[off+4:]))
		if sz < 8 || hsz < 8 || hsz > sz || off+sz > len(b) {
			return m, ErrManifest
		}
		c := b[off : off+sz]
		switch typ {
		case 0x0001:
			p, err := stringPool(c)
			if err != nil {
				return m, err
			}
			pool = p
		case 0x0180:
			for i := hsz; i+4 <= len(c); i += 4 {
				resIDs = append(resIDs, le.Uint32(c[i:]))
			}
		case 0x0102:
			// the first element is <manifest>
			if hsz < 16 || len(c) < hsz+20 {
				return m, ErrManifest
			}
			ext := c[hsz:]
			if str(pool, le.Uint32(ext[4:])) != "manifest" {
				return m, ErrManifest
			}
			aStart := int(le.Uint16(ext[8:]))
			aSize := int(le.Uint16(ext[10:]))
			aCount := int(le.Uint16(ext[12:]))
			if aSize < 20 || hsz+aStart+aSize*aCount > len(c) {
				return m, ErrManifest
			}
			for i := 0; i < aCount; i++ {
				a := c[hsz+aStart+i*aSize:]
				ni := le.Uint32(a[4:])
				raw := le.Uint32(a[8:])
				dt := a[15]
				data := le.Uint32(a[16:])
				name := str(pool, ni)
				var id uint32
				if int(ni) < len(resIDs) {
					id = resIDs[ni]
				}
				sval := func() string {
					if raw != 0xffffffff {
						return str(pool, raw)
					}
					if dt == 0x03 {
						return str(pool, data)
					}
					return ""
				}
				switch {
				case name == "package":
					m.pkg = sval()
				case name == "versionName" || id == resVersionName:
					m.versionName = sval()
				case name == "versionCode" || id == resVersionCode:
					if dt >= 0x10 && dt <= 0x11 {
						m.versionCode = int64(data)
					}
				}
			}
			if m.pkg == "" {
				return m, ErrManifest
			}
			return m, nil
		}
		off += sz
	}
	return m, ErrManifest
}

func str(pool []string, i uint32) string {
	if int64(i) >= int64(len(pool)) {
		return ""
	}
	return pool[i]
}

// a string pool chunk's strings, utf-8 or utf-16
func stringPool(c []byte) ([]string, error) {
	le := binary.LittleEndian
	if len(c) < 28 {
		return nil, ErrManifest
	}
	count := int(le.Uint32(c[8:]))
	flags := le.Uint32(c[16:])
	start := int(le.Uint32(c[20:]))
	hsz := int(le.Uint16(c[2:]))
	if count > 1<<16 || hsz+count*4 > len(c) || start > len(c) {
		return nil, ErrManifest
	}
	utf8 := flags&(1<<8) != 0
	out := make([]string, count)
	for i := 0; i < count; i++ {
		o := start + int(le.Uint32(c[hsz+i*4:]))
		if o < 0 || o >= len(c) {
			return nil, ErrManifest
		}
		s, ok := poolString(c[o:], utf8)
		if !ok {
			return nil, ErrManifest
		}
		out[i] = s
	}
	return out, nil
}

func poolString(b []byte, utf8 bool) (string, bool) {
	if utf8 {
		// the utf-16 length, then the utf-8 length, each one or two bytes
		_, b, ok := len8(b)
		if !ok {
			return "", false
		}
		n, b, ok := len8(b)
		if !ok || n > len(b) {
			return "", false
		}
		return string(b[:n]), true
	}
	if len(b) < 2 {
		return "", false
	}
	n := int(binary.LittleEndian.Uint16(b))
	b = b[2:]
	if n&0x8000 != 0 {
		if len(b) < 2 {
			return "", false
		}
		n = (n&0x7fff)<<16 | int(binary.LittleEndian.Uint16(b))
		b = b[2:]
	}
	if n*2 > len(b) {
		return "", false
	}
	u := make([]uint16, n)
	for i := range u {
		u[i] = binary.LittleEndian.Uint16(b[i*2:])
	}
	return string(utf16.Decode(u)), true
}

func len8(b []byte) (int, []byte, bool) {
	if len(b) < 1 {
		return 0, nil, false
	}
	n := int(b[0])
	if n&0x80 != 0 {
		if len(b) < 2 {
			return 0, nil, false
		}
		return (n&0x7f)<<8 | int(b[1]), b[2:], true
	}
	return n, b[1:], true
}
