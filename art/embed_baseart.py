#!/usr/bin/env python3
"""
Extract the baseArt raster from the reference HTML, crop it to 140x90 (drop the
leftmost column and the bottom 5 rows), and write art/leviathan.txt.

The portrait is never embedded in a contract. At deployment it is sliced into 100
tiles, each collapsed (scrambled) and stored in its Citizen; no contract holds the
whole. The frontend reads the same art/leviathan.txt.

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
print(f"wrote art/leviathan.txt ({W}x{H})")
