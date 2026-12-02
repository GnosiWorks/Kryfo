// SPDX-License-Identifier: GPL-3.0-or-later
package qrread

import (
	"errors"
	"math"
	"math/rand"
	"testing"
	"time"

	"github.com/makiuchi-d/gozxing"
	"github.com/makiuchi-d/gozxing/qrcode"
)

const link = "kryfo://add/k1?n=Mira&v=4&d=OBNXk2c2Fj0Lw1mZ8Vt3QpR7yHs9"

type pic struct {
	w, h int
	p    []byte
}

func blank(w, h int, v byte) pic {
	p := make([]byte, w*h)
	for i := range p {
		p[i] = v
	}
	return pic{w, h, p}
}

// the code drawn side x side, black on white, with its quiet zone
func code(t testing.TB, text string, side int) pic {
	m, err := qrcode.NewQRCodeWriter().Encode(text, gozxing.BarcodeFormat_QR_CODE, side, side,
		map[gozxing.EncodeHintType]interface{}{gozxing.EncodeHintType_MARGIN: 4})
	if err != nil {
		t.Fatal(err)
	}
	out := blank(m.GetWidth(), m.GetHeight(), 255)
	for y := 0; y < out.h; y++ {
		for x := 0; x < out.w; x++ {
			if m.Get(x, y) {
				out.p[y*out.w+x] = 0
			}
		}
	}
	return out
}

// [c] pasted into [into] at x, y, turned by deg around its centre
func paste(into, c pic, x0, y0 int, deg float64) {
	a := deg * math.Pi / 180
	cos, sin := math.Cos(a), math.Sin(a)
	cx, cy := float64(c.w)/2, float64(c.h)/2
	// every pixel the turned code covers, read back from the code
	r := int(math.Hypot(cx, cy)) + 1
	for y := -r; y < r; y++ {
		for x := -r; x < r; x++ {
			sx := cos*float64(x) + sin*float64(y) + cx
			sy := -sin*float64(x) + cos*float64(y) + cy
			if sx < 0 || sy < 0 || int(sx) >= c.w || int(sy) >= c.h {
				continue
			}
			dx, dy := x0+r+x, y0+r+y
			if dx < 0 || dy < 0 || dx >= into.w || dy >= into.h {
				continue
			}
			into.p[dy*into.w+dx] = c.p[int(sy)*c.w+int(sx)]
		}
	}
}

func TestReadsACode(t *testing.T) {
	c := code(t, link, 400)
	got, err := Read(c.p, c.w, c.h)
	if err != nil || got != link {
		t.Fatalf("got %q, %v", got, err)
	}
}

func TestReadsAScreenshot(t *testing.T) {
	// a dark app page 1080 x 2340 shrunk to dart's first 1200 long side
	shot := blank(554, 1200, 13)
	paste(shot, code(t, link, 370), 90, 300, 0)
	got, err := Read(shot.p, shot.w, shot.h)
	if err != nil || got != link {
		t.Fatalf("got %q, %v", got, err)
	}
}

func TestReadsATurnedGrainyPhoto(t *testing.T) {
	r := rand.New(rand.NewSource(7))
	desk := blank(2400, 1800, 64)
	paste(desk, code(t, link, 380), 1400, 1000, 23)
	for i := range desk.p {
		v := int(desk.p[i]) + r.Intn(31) - 15
		desk.p[i] = byte(max(0, min(255, v)))
	}
	got, err := Read(desk.p, desk.w, desk.h)
	if err != nil || got != link {
		t.Fatalf("got %q, %v", got, err)
	}
}

func TestReadsLightOnDark(t *testing.T) {
	c := code(t, link, 300)
	for i := range c.p {
		c.p[i] = 255 - c.p[i]
	}
	got, err := Read(c.p, c.w, c.h)
	if err != nil || got != link {
		t.Fatalf("got %q, %v", got, err)
	}
}

func TestReadsAMirroredCode(t *testing.T) {
	c := code(t, link, 300)
	m := blank(c.w, c.h, 255)
	for y := 0; y < c.h; y++ {
		for x := 0; x < c.w; x++ {
			m.p[y*c.w+x] = c.p[y*c.w+c.w-1-x]
		}
	}
	got, err := Read(m.p, m.w, m.h)
	if err != nil || got != link {
		t.Fatalf("got %q, %v", got, err)
	}
}

func TestNoCodeIsNone(t *testing.T) {
	r := rand.New(rand.NewSource(3))
	n := blank(1200, 900, 0)
	r.Read(n.p)
	for _, p := range []pic{n, blank(800, 600, 255), blank(1, 1, 0)} {
		if got, err := Read(p.p, p.w, p.h); !errors.Is(err, ErrNone) || got != "" {
			t.Fatalf("%dx%d: got %q, %v", p.w, p.h, got, err)
		}
	}
}

func TestSizesAreChecked(t *testing.T) {
	for _, c := range []struct{ n, w, h int }{
		{0, 0, 0},
		{10, 5, 3},
		{10, -2, -5},
		{(EdgeMost + 1) * 2, EdgeMost + 1, 2},
		{2 * (EdgeMost + 1), 2, EdgeMost + 1},
	} {
		if _, err := Read(make([]byte, c.n), c.w, c.h); !errors.Is(err, ErrSize) {
			t.Fatalf("%v: %v", c, err)
		}
	}
}

func TestTheBiggestPictureIsQuick(t *testing.T) {
	r := rand.New(rand.NewSource(5))
	n := blank(EdgeMost, EdgeMost, 0)
	r.Read(n.p)
	start := time.Now()
	if _, err := Read(n.p, n.w, n.h); !errors.Is(err, ErrNone) {
		t.Fatal(err)
	}
	if d := time.Since(start); d > 15*time.Second {
		t.Fatalf("took %v", d)
	}
}

// finder shapes (1:1:3:1:1) tiled at module sizes 1, 2 and 3 px: without
// the points cap the finder's search is cubic in them, 72 s at 1200 px
func tiledFinders(side int) pic {
	p := blank(side, side, 255)
	y0, row := 0, 0
	for y0 < side {
		m := row%3 + 1
		for x0, col := 0, 0; x0 < side; col++ {
			mm := (row+col)%3 + 1
			for dy := 0; dy < 7*mm && y0+dy < side; dy++ {
				for dx := 0; dx < 7*mm && x0+dx < side; dx++ {
					ry, rx := dy/mm, dx/mm
					ring := min(min(ry, 6-ry), min(rx, 6-rx))
					if ring != 1 {
						p.p[(y0+dy)*side+x0+dx] = 0
					}
				}
			}
			x0 += 7*mm + mm
		}
		y0 += 7*m*3/2 + m
		row++
	}
	return p
}

func TestTiledFindersEndQuickly(t *testing.T) {
	for _, side := range []int{300, 1200, EdgeMost} {
		p := tiledFinders(side)
		before := cuts.Load()
		start := time.Now()
		got, err := Read(p.p, p.w, p.h)
		if d := time.Since(start); d > 5*time.Second {
			t.Fatalf("%d px took %v", side, d)
		}
		if err == nil {
			t.Fatalf("%d px read %q", side, got)
		}
		// the cap is what ended it, not a quick miss
		if cuts.Load() == before {
			t.Fatalf("%d px: no attempt was cut off", side)
		}
	}
	// a real code still reads after the cap was hit on another attempt
	c := code(t, link, 400)
	if got, err := Read(c.p, c.w, c.h); err != nil || got != link {
		t.Fatalf("got %q, %v", got, err)
	}
}

// random pixels and pieces of real codes: an error or a text, never a
// panic out of Read or a hang
func FuzzRead(f *testing.F) {
	c := code(f, link, 120)
	f.Add(c.p, uint16(c.w))
	f.Add([]byte{0, 255, 0, 255}, uint16(2))
	f.Fuzz(func(t *testing.T, p []byte, w uint16) {
		if w == 0 || len(p) == 0 {
			return
		}
		h := len(p) / int(w)
		if h == 0 {
			return
		}
		got, err := Read(p[:int(w)*h], int(w), h)
		if err == nil && (got == "" || len(got) > TextMost) {
			t.Fatalf("text %q", got)
		}
	})
}
