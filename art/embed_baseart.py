#!/usr/bin/env python3
"""
Extract the baseArt raster from the reference HTML, crop it to 140x90 (drop the
leftmost column and the bottom 5 rows), and embed the bytes into src/Leviathan.sol
(the hex literal on the line marked `// ART`). Also writes art/leviathan.txt, which the
frontend reads, so the exhibition image and the on-chain image are the same bytes.

Usage: python3 art/embed_baseart.py [path-to-source.html]
"""
import re
import sys

W, H = 140, 90
SRC = sys.argv[1] if len(sys.argv) > 1 else "art/baseart_source.html"

raw = re.search(r"const baseArt = String\.raw`(.*?)`;", open(SRC).read(), re.S).group(1)
lines = raw.split("\n")
if lines and lines[0] == "":
    lines = lines[1:]
w0 = max(len(l) for l in lines)
grid = [l.ljust(w0, " ")[1:1 + W] for l in lines[:H]]
assert len(grid) == H and all(len(r) == W for r in grid)

open("art/leviathan.txt", "w").write("\n".join(grid) + "\n")

flat = "".join(grid)
for ch in flat:
    if not (0x20 <= ord(ch) <= 0x7E):
        raise SystemExit(f"non-ASCII byte {ord(ch):#x}")
hexstr = "".join("{:02x}".format(ord(c)) for c in flat)

path = "src/Leviathan.sol"
sol = open(path).read()
sol, n = re.subn(r'hex"[0-9a-f]*"(\s*;\s*//\s*ART)', 'hex"' + hexstr + r'"\1', sol)
if n != 1:
    raise SystemExit("could not find the hex\"...\"; // ART marker in Leviathan.sol")
open(path, "w").write(sol)
print(f"embedded {len(flat)} bytes ({W}x{H}) into {path}")
