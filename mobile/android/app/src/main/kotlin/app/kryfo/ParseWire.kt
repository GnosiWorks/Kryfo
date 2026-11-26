// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

// what the app and the parse process (ParseService) say to each other, and
// the app's checks on every answer. the parse process reads files nobody
// vouches for, so the app takes nothing it says on trust: numbers only,
// each held against the app's own limits
object ParseWire {
    const val PROCESS = ":parse"

    // the calls
    const val OPEN = 1
    const val RENDER = 2
    const val FIND = 3
    const val CLOSE = 4

    // a picture (heic, avif) drawn apart: a descriptor and a long edge in,
    // a width, a height and its pixels out. one call, nothing kept
    const val PICTURE = 5

    // the first number of every answer. an empty answer reads as 0, so
    // nothing here is 0
    const val OK = 1
    const val LOCKED = 2
    const val UNREADABLE = 3
    const val GONE = 4

    // the most pixels one page may take: a huge page is drawn smaller
    const val MOST_PIXELS = 4_200_000

    // a pdf with more pages is not drawn: every page is opened once to
    // read its size
    const val MOST_PAGES = 5000

    // a page's side in points. the format's own limit is 14,400
    const val MOST_SIDE = 200_000

    // how long a call may take before the parse process is let go, in ms
    const val OPEN_MS = 30_000L
    const val RENDER_MS = 30_000L
    const val FIND_MS = 120_000L
    const val CLOSE_MS = 5_000L
    const val PICTURE_MS = 20_000L

    // the most a picture file may be, and the most a side of it may claim
    const val MOST_PICTURE_BYTES = 64 * 1024 * 1024
    const val MOST_PICTURE_SIDE = 65_535

    // a drawn picture's size: no longer than the edge asked, within the
    // pixel limit. the byte count follows from it
    fun pictured(w: Int, h: Int, edge: Int): Boolean =
        w in 1..edge && h in 1..edge && w.toLong() * h <= MOST_PIXELS

    // an open's answer: pages in range, a width and a height for the first
    // page or for every page, each a size a page can have
    fun opened(pages: Int, sizes: IntArray?, first: Boolean): Boolean {
        if (sizes == null || pages < 1 || pages > MOST_PAGES) return false
        if (sizes.size != if (first) 2 else pages * 2) return false
        return sizes.all { it in 1..MOST_SIDE }
    }

    // a drawn page's size: no wider than asked, within the pixel limit.
    // the byte count follows from it, so nothing else is taken from there
    fun drawn(w: Int, h: Int, asked: Int): Boolean =
        w in 1..asked && h >= 1 && w.toLong() * h <= MOST_PIXELS

    // the pages a search named: real pages, each once, in order. null when
    // the answer is not a list of pages of this document
    fun found(hits: IntArray?, pages: Int): List<Int>? {
        if (hits == null || hits.size > pages) return null
        var last = -1
        for (p in hits) {
            if (p <= last || p >= pages) return null
            last = p
        }
        return hits.toList()
    }
}
