// SPDX-License-Identifier: GPL-3.0-or-later
package app.kryfo

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

// the app's checks on what the parse process answers: it reads files nobody
// vouches for, so each number is held against the app's own limits
class ParseWireTest {
    @Test
    fun anOpenNamesRealPagesWithRealSizes() {
        assertTrue(ParseWire.opened(1, intArrayOf(612, 792), false))
        assertTrue(ParseWire.opened(3, intArrayOf(612, 792), true))
        assertTrue(ParseWire.opened(2, intArrayOf(612, 792, 1, ParseWire.MOST_SIDE), false))
        assertTrue(ParseWire.opened(ParseWire.MOST_PAGES, intArrayOf(10, 10), true))
    }

    @Test
    fun anOpenWithOddNumbersIsRefused() {
        assertFalse(ParseWire.opened(1, null, false))
        assertFalse(ParseWire.opened(0, intArrayOf(), false))
        assertFalse(ParseWire.opened(-1, intArrayOf(612, 792), true))
        assertFalse(ParseWire.opened(ParseWire.MOST_PAGES + 1, intArrayOf(612, 792), true))
        assertFalse(ParseWire.opened(Int.MAX_VALUE, intArrayOf(612, 792), true))
        // a size for every page, or for the first alone
        assertFalse(ParseWire.opened(2, intArrayOf(612, 792), false))
        assertFalse(ParseWire.opened(2, intArrayOf(612, 792, 612, 792), true))
        assertFalse(ParseWire.opened(1, intArrayOf(612), false))
        assertFalse(ParseWire.opened(1, intArrayOf(612, 792, 5), false))
        // no page is nothing wide, or wider than a page can be
        assertFalse(ParseWire.opened(1, intArrayOf(0, 792), false))
        assertFalse(ParseWire.opened(1, intArrayOf(612, -792), false))
        assertFalse(ParseWire.opened(1, intArrayOf(ParseWire.MOST_SIDE + 1, 792), false))
        assertFalse(ParseWire.opened(1, intArrayOf(612, Int.MIN_VALUE), false))
    }

    @Test
    fun aDrawnPageFitsWhatWasAsked() {
        assertTrue(ParseWire.drawn(100, 129, 100))
        // drawn smaller, when the page is huge
        assertTrue(ParseWire.drawn(80, 4000, 100))
        assertTrue(ParseWire.drawn(2049, 2049, 4000))
        assertFalse(ParseWire.drawn(101, 129, 100))
        assertFalse(ParseWire.drawn(0, 129, 100))
        assertFalse(ParseWire.drawn(100, 0, 100))
        assertFalse(ParseWire.drawn(-100, -129, 100))
        assertFalse(ParseWire.drawn(2050, 2050, 4000))
        // a product that wraps an int around is still too many pixels
        assertFalse(ParseWire.drawn(65536, 65536, 65536))
        assertFalse(ParseWire.drawn(Int.MAX_VALUE, Int.MAX_VALUE, Int.MAX_VALUE))
        assertFalse(ParseWire.drawn(1, 1, 0))
    }

    @Test
    fun aDrawnPictureFitsItsEdgeAndThePixelLimit() {
        assertTrue(ParseWire.pictured(900, 675, 900))
        assertTrue(ParseWire.pictured(1, 1, 1))
        assertTrue(ParseWire.pictured(2049, 2049, 4096))
        assertFalse(ParseWire.pictured(901, 675, 900))
        assertFalse(ParseWire.pictured(675, 901, 900))
        assertFalse(ParseWire.pictured(0, 675, 900))
        assertFalse(ParseWire.pictured(900, -1, 900))
        assertFalse(ParseWire.pictured(4096, 4096, 4096))
        assertFalse(ParseWire.pictured(Int.MAX_VALUE, Int.MAX_VALUE, Int.MAX_VALUE))
        assertFalse(ParseWire.pictured(1, 1, 0))
    }

    @Test
    fun aSearchNamesPagesOfTheDocumentInOrder() {
        assertEquals(listOf<Int>(), ParseWire.found(intArrayOf(), 3))
        assertEquals(listOf(0, 2), ParseWire.found(intArrayOf(0, 2), 3))
        assertNull(ParseWire.found(null, 3))
        assertNull(ParseWire.found(intArrayOf(3), 3))
        assertNull(ParseWire.found(intArrayOf(-1), 3))
        assertNull(ParseWire.found(intArrayOf(1, 1), 3))
        assertNull(ParseWire.found(intArrayOf(2, 0), 3))
        assertNull(ParseWire.found(intArrayOf(0, 1, 2, 2), 3))
    }

    @Test
    fun anEmptyAnswerIsNotAYes() {
        // a parcel read past its end gives 0
        for (s in listOf(ParseWire.OK, ParseWire.LOCKED, ParseWire.UNREADABLE, ParseWire.GONE)) {
            assertTrue(s != 0)
        }
    }
}
