#!/usr/bin/env python3
"""
Phase A: from art/leviathan.txt (12,600 chars, 5 glyphs), derive each Citizen's 30-star
constellation and prove it losslessly encodes that Citizen's 126 body glyphs, and that
all 100 constellations reconstruct the original image byte-for-byte.

  body position   p = 127 * (126*i + j) mod 12600          (whole-canvas dispersion)
  glyph -> digit  ' .-+#' -> 0..4
  R = sum d[j] * 5^j                                        (little-endian base-5)
  R -> 30 sorted positions c   (combinatorial number system, colex)
  s = 127 * c mod 12600                                     (visual scatter)   <- stored
  decode: c = 4663 * s mod 12600 ; sort ; rank -> R ; base5 -> digits

Writes art/constellations.json = [{index, lo, hi}, ...]  (30 x 14-bit packed).
"""
import json
from math import comb

W, H, SIZE, CITIZENS, PER, STEP, INV = 140, 90, 12600, 100, 126, 127, 4663
GLYPHS = " .-+#"
DIGIT = {g: i for i, g in enumerate(GLYPHS)}
assert STEP * INV % SIZE == 1

art = open("art/leviathan.txt").read().replace("\n", "")
assert len(art) == SIZE, len(art)
assert set(art) <= set(GLYPHS), set(art) - set(GLYPHS)

# 30 stars are the minimum: C(12600,29) < 5^126 <= C(12600,30)
assert comb(SIZE, 29) < 5 ** PER <= comb(SIZE, 30)


def body_position(i, j):
    return STEP * (PER * i + j) % SIZE


def largest_v(N, k):
    lo, hi = 0, SIZE
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if comb(mid, k) <= N:
            lo = mid
        else:
            hi = mid - 1
    return lo


def unrank(R):  # colex: R -> ascending [c0<c1<...<c29]
    a = [0] * 30
    for m in range(29, -1, -1):
        v = largest_v(R, m + 1)
        a[m] = v
        R -= comb(v, m + 1)
    return a


def rank(a):  # ascending 30 positions -> R
    return sum(comb(a[m], m + 1) for m in range(30))


def encode(i):
    R = 0
    for j in range(PER - 1, -1, -1):
        R = R * 5 + DIGIT[art[body_position(i, j)]]
    c = unrank(R)
    stars = [STEP * ci % SIZE for ci in c]
    lo = sum(stars[k] << (14 * k) for k in range(18))
    hi = sum(stars[18 + k] << (14 * k) for k in range(12))
    return lo, hi, stars


def decode(lo, hi):
    stars = [(lo >> (14 * k)) & 0x3FFF for k in range(18)]
    stars += [(hi >> (14 * k)) & 0x3FFF for k in range(12)]
    c = sorted((INV * s % SIZE) for s in stars)
    R = rank(c)
    glyphs = []
    for _ in range(PER):
        glyphs.append(GLYPHS[R % 5])
        R //= 5
    return glyphs


out = []
grid = [" "] * SIZE
for i in range(CITIZENS):
    lo, hi, stars = encode(i)
    assert len(set(stars)) == 30, f"citizen {i}: stars not unique"
    assert all(0 <= s < SIZE for s in stars)
    glyphs = decode(lo, hi)
    want = [art[body_position(i, j)] for j in range(PER)]
    assert glyphs == want, f"citizen {i}: roundtrip mismatch"
    for j in range(PER):
        grid[body_position(i, j)] = glyphs[j]
    out.append({"index": i, "lo": hex(lo), "hi": hex(hi)})

assert "".join(grid) == art, "full reconstruction mismatch"

json.dump(out, open("art/constellations.json", "w"), indent=0)
print(f"OK  {CITIZENS} constellations, 30 stars each, reconstruct {W}x{H} byte-for-byte")
print(f"    wrote art/constellations.json")
