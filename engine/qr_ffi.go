// SPDX-License-Identifier: GPL-3.0-or-later
package main

// a qr code read from a picture on a computer: dart draws the picture in a
// throwaway isolate with its caps, and only its grey pixels come here

import "C"

import (
	"unsafe"

	"github.com/halo/engine/qrread"
)

// the text of the first qr code in w*h grey bytes at [cGrey], or nil when
// there is none or the sizes are wrong. the pixels are read in place, during
// the call only; dart frees the text with HaloFree
//
//export HaloQrGrey
func HaloQrGrey(cGrey *C.uchar, w, h C.int) *C.char {
	if cGrey == nil || w <= 0 || h <= 0 || w > qrread.EdgeMost || h > qrread.EdgeMost {
		return nil
	}
	grey := unsafe.Slice((*byte)(unsafe.Pointer(cGrey)), int(w)*int(h))
	text, err := qrread.Read(grey, int(w), int(h))
	if err != nil {
		return nil
	}
	return C.CString(text)
}
