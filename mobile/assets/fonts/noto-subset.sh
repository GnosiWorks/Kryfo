#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# the noto fallbacks behind kryfo's own fonts, cut down to the scripts they
# are there for. fraunces, instrument sans and jetbrains mono draw latin; these
# only ever draw what those lack: cyrillic, arabic with persian and urdu,
# devanagari for hindi, bengali, burmese and ethiopic for amharic. one stands
# in for instrument sans in vietnamese, which stacks accents instrument sans
# does not have. japanese and korean get kana, hangul and a common set of
# characters plus every one their strings use; the app draws them only in
# those two languages.
#
# sources: google/fonts at the commit below, checked by sha256. tools:
# fonttools 4.66.0. same inputs, same commands, same bytes out.
#
#   ./noto-subset.sh <dir with the downloaded noto files>
#
# the japanese and korean cuts read lib/l10n/app_ja.arb and app_ko.arb: run
# it again when their strings change.
set -euo pipefail
SRC=${1:?dir with the noto source files}
OUT=$(cd "$(dirname "$0")" && pwd)
# fonttools stamps "now" into each font's header unless told otherwise.
# the source commit's date instead (2026-09-24T09:58:38Z), so a rerun is the same bytes.
export SOURCE_DATE_EPOCH=1790243918
# google/fonts 23e54b51ddffbc7713c583748e3bd86f62b1fa4a
declare -A SUM=(
  ["NotoSerif[wdth,wght].ttf"]=4d8e6761424656867019081a1a01336f3cb086982682698714054fc33f782713
  ["NotoSerif-Italic[wdth,wght].ttf"]=e87acbc6c0efd0d9a20d6a8cbbda2b266c14be3a3a6f5af8ec9d7b2460570ad1
  ["NotoSans[wdth,wght].ttf"]=bfb7bb691513f12e734dc346c03a03f784912432d7e3fa8e56efcf906fe86b3d
  ["NotoNaskhArabic[wght].ttf"]=67b5a525a661b607971fbd3f96a81b89d3a768e74534fca84f18ac97e6fab72f
  ["NotoSansArabic[wdth,wght].ttf"]=63111b5b2e074dd48cc67692e0a2726d86ee94c1c37fe8598257b7b4e87e869e
  ["NotoSansDevanagari[wdth,wght].ttf"]=14ec4af41f27482216d1c2229f417ff9b1425e1babb014e57d1d40d03229853e
  ["NotoSansBengali[wdth,wght].ttf"]=dcd42978094e584a849c84a51450eeac40c8826057d566ea6d4b9627a403a05a
  ["NotoSansMyanmar[wdth,wght].ttf"]=7abbbfbe2514105d7ce94937aee3feb2ba89b73a256c8b77b5866bd9b83e32ec
  ["NotoSansEthiopic[wdth,wght].ttf"]=0dbccc00b22d180ebd6a4bd8a733918a29e709fa6798023adc3e6cd40da65077
  ["NotoSansJP[wght].ttf"]=c2f3b4d463500a2ddcd3849cded1fceeb9fd6d1c32e6cbecd568453ba50fc68f
  ["NotoSansKR[wght].ttf"]=194018e6b2b293a7964f037b25c0249ce1418bc9ab3c971060a03aa57861e252
)
for f in "${!SUM[@]}"; do
  echo "${SUM[$f]}  $SRC/$f" | sha256sum -c --quiet -
done

# cyrillic and its supplement, and the numero sign
CYR=U+0400-052F,U+2116
# arabic with the persian letters, digits and punctuation in it, and what
# arabic and persian text uses around them: the spaces, ascii punctuation,
# « » · ° ×, quotes, dashes, the minus sign, the joiners and direction marks,
# and the rial sign. latin letters and digits stay with our fonts, so latin
# words keep their typeface. the sources have no embedding or isolate controls.
# the zero-width joiner is safe to claim: fallback goes by grapheme, so emoji
# sequences stay whole.
ARAB=U+0020-002F,U+003A-0040,U+005B-0060,U+007B-007E,U+00A0,U+00AB,U+00B0,U+00B7,U+00BB,U+00D7,U+0600-06FF,U+2009,U+200B-2010,U+2013-2014,U+2018-2019,U+201C-201D,U+2022,U+2026,U+202F,U+2039-203A,U+2212,U+FDFC
# latin with every vietnamese letter (precomposed, and the combining marks),
# general punctuation, the dong and euro signs
VIET=U+0020-007E,U+00A0-017F,U+01A0-01A1,U+01AF-01B0,U+0300-0303,U+0306,U+0309,U+0323,U+1EA0-1EF9,U+2000-206F,U+20AB-20AC
# devanagari and its extended block, the joiners hindi spelling uses, the
# dotted circle a lone vowel sign is drawn on, and the rupee sign. latin
# letters, digits and punctuation stay with our fonts.
DEVA=U+0900-097F,U+200C-200D,U+20B9,U+25CC,U+A8E0-A8FF
# bengali, its two dandas (in the devanagari block), the joiners and the
# dotted circle. its own digits and the taka sign are in the block.
BENG=U+0964-0965,U+0980-09FF,U+200C-200D,U+25CC
# burmese with the pali letters in its block, the zero width space burmese
# breaks lines at, the joiners and the dotted circle
MYMR=U+1000-109F,U+200B-200D,U+25CC
# ethiopic and its supplement: amharic's syllables, punctuation and numbers
ETHI=U+1200-139F
# what japanese and korean text has around its letters: cjk punctuation and
# the full-width forms
CJKP=U+3000-303F,U+FF01-FF60
# japanese: kana, the half-width kana, the 2,136 joyo kanji (joyo-kanji.txt)
# and every character app_ja.arb uses outside ascii
JPAN=$CJKP,U+3040-30FF,U+31F0-31FF,U+FF61-FF9F,$(python3 -I - "$OUT/joyo-kanji.txt" "$OUT/../../lib/l10n/app_ja.arb" <<'PY'
import json, sys
cs = {int(l[2:], 16) for l in open(sys.argv[1]) if l.startswith('U+')}
for v in json.load(open(sys.argv[2])).values():
    if isinstance(v, str):
        cs |= {ord(c) for c in v if ord(c) >= 0x2E80}
print(','.join('U+%04X' % c for c in sorted(cs)))
PY
)
# korean: compatibility jamo, the 2,350 syllables of ks x 1001 (the ones
# euc-kr has two bytes for) and every character app_ko.arb uses outside ascii
KORE=$CJKP,U+3131-318E,$(python3 -I - "$OUT/../../lib/l10n/app_ko.arb" <<'PY'
import json, sys
cs = set()
for c in range(0xAC00, 0xD7A4):
    try:
        if len(chr(c).encode('euc_kr')) == 2:
            cs.add(c)
    except UnicodeEncodeError:
        pass
for v in json.load(open(sys.argv[1])).values():
    if isinstance(v, str):
        cs |= {ord(c) for c in v if ord(c) >= 0x2E80}
print(','.join('U+%04X' % c for c in sorted(cs)))
PY
)

cut() { # in out unicodes axis-limits...
  local in=$1 out=$2 uni=$3; shift 3
  local tmp; tmp=$(mktemp --suffix=.ttf)
  fonttools varLib.instancer "$in" "$@" -o "$tmp" -q
  pyftsubset "$tmp" --unicodes="$uni" --layout-features='*' --no-hinting \
    --name-IDs='*' --name-languages=0x409 --drop-tables+=DSIG \
    --output-file="$OUT/$out"
  rm -f "$tmp"
  echo "$out $(stat -c%s "$OUT/$out")"
}

cut "$SRC/NotoSerif[wdth,wght].ttf"        NotoSerif-Cyrillic.ttf        "$CYR"  wdth=100 wght=300:700
cut "$SRC/NotoSerif-Italic[wdth,wght].ttf" NotoSerif-Cyrillic-Italic.ttf "$CYR"  wdth=100 wght=300:700
cut "$SRC/NotoSans[wdth,wght].ttf"         NotoSans-Cyrillic.ttf         "$CYR"  wdth=100 wght=400:700
cut "$SRC/NotoNaskhArabic[wght].ttf"       NotoNaskhArabic-Kryfo.ttf     "$ARAB" wght=400:700
cut "$SRC/NotoSansArabic[wdth,wght].ttf"   NotoSansArabic-Kryfo.ttf      "$ARAB" wdth=100 wght=400:700
cut "$SRC/NotoSans[wdth,wght].ttf"         NotoSans-Vietnamese.ttf       "$VIET" wdth=100 wght=400:700
cut "$SRC/NotoSansDevanagari[wdth,wght].ttf" NotoSansDevanagari-Kryfo.ttf "$DEVA" wdth=100 wght=400:700
cut "$SRC/NotoSansBengali[wdth,wght].ttf"  NotoSansBengali-Kryfo.ttf  "$BENG" wdth=100 wght=400:700
cut "$SRC/NotoSansMyanmar[wdth,wght].ttf"  NotoSansMyanmar-Kryfo.ttf  "$MYMR" wdth=100 wght=400:700
cut "$SRC/NotoSansEthiopic[wdth,wght].ttf" NotoSansEthiopic-Kryfo.ttf "$ETHI" wdth=100 wght=400:700
cut "$SRC/NotoSansJP[wght].ttf"            NotoSansJP-Kryfo.ttf       "$JPAN" wght=400:700
cut "$SRC/NotoSansKR[wght].ttf"            NotoSansKR-Kryfo.ttf       "$KORE" wght=400:700
