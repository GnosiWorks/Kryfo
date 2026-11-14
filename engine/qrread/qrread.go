// SPDX-License-Identifier: GPL-3.0-or-later

// Package qrread finds the first qr code in a picture's grey pixels. the
// picture itself is drawn elsewhere (dart's own decoders, in a throwaway
// isolate, with caps on bytes and pixels): this side never sees a file,
// only width x height bytes of luminance, and pure go reads them, so a
// hostile picture meets no c code on a computer.
package qrread

import (
	"errors"
	"fmt"

	"github.com/makiuchi-d/gozxing"
	"github.com/makiuchi-d/gozxing/qrcode"
)

// the long side dart sends at most (it shrinks to 1200, then 2400)
const EdgeMost = 2400

// a code's text past this is no code of anyone's (a qr holds under 3 kB)
const TextMost = 8 << 10

// ErrSize: pixels that do not match their size, or past the caps
var ErrSize = errors.New("qrread: size")

// ErrNone: no qr code in the picture
var ErrNone = errors.New("qrread: none")

// Read gives the text of the first qr code in grey (w*h bytes, row by row,
// 0 black, 255 white). light on dark codes read too
func Read(grey []byte, w, h int) (text string, err error) {
	if w <= 0 || h <= 0 || w > EdgeMost || h > EdgeMost || len(grey) != w*h {
		return "", ErrSize
	}
	// a reader bug is no code, never a crash of the app it runs in
	defer func() {
		if r := recover(); r != nil {
			text, err = "", fmt.Errorf("qrread: %v", r)
		}
	}()
	src, err := gozxing.NewPlanarYUVLuminanceSource(grey, w, h, 0, 0, w, h, false)
	if err != nil {
		return "", ErrSize
	}
	hints := map[gozxing.DecodeHintType]interface{}{
		gozxing.DecodeHintType_TRY_HARDER: true,
	}
	reader := qrcode.NewQRCodeReader()
	for _, s := range []gozxing.LuminanceSource{src, src.Invert()} {
		for _, bin := range []gozxing.Binarizer{
			gozxing.NewHybridBinarizer(s),
			gozxing.NewGlobalHistgramBinarizer(s),
		} {
			bmp, err := gozxing.NewBinaryBitmap(bin)
			if err != nil {
				continue
			}
			res, err := reader.Decode(bmp, hints)
			reader.Reset()
			if err != nil || res == nil {
				continue
			}
			t := res.GetText()
			if t == "" || len(t) > TextMost {
				continue
			}
			return t, nil
		}
	}
	return "", ErrNone
}
