#!/usr/bin/env python3
"""Draw pi's logo (the 4x4 pixel grid from pi-logo.js) as a 1024px app icon PNG. No dependencies."""
import struct, sys, zlib

CORAL, BLUE, YELLOW = (228, 138, 122), (79, 142, 179), (234, 182, 93)
BG = (30, 30, 46)  # Catppuccin Mocha base, like the rest of the setup
GRID = [  # from pi-logo.js
    [CORAL, CORAL, CORAL, None],
    [BLUE,  None,  CORAL, None],
    [BLUE,  BLUE,  None,  YELLOW],
    [BLUE,  None,  None,  YELLOW],
]
SIZE, BODY, MARGIN, RADIUS, CELL = 1024, 824, 100, 185, 120
LOGO0 = (SIZE - 4 * CELL) // 2

def inside_body(x, y):
    lo, hi = MARGIN, MARGIN + BODY - 1
    if not (lo <= x <= hi and lo <= y <= hi):
        return False
    cx = min(max(x, lo + RADIUS), hi - RADIUS)
    cy = min(max(y, lo + RADIUS), hi - RADIUS)
    return (x - cx) ** 2 + (y - cy) ** 2 <= RADIUS ** 2

def pixel(x, y):
    if not inside_body(x, y):
        return (0, 0, 0, 0)
    gx, gy = (x - LOGO0) // CELL, (y - LOGO0) // CELL
    if 0 <= gx < 4 and 0 <= gy < 4 and x >= LOGO0 and y >= LOGO0 and GRID[gy][gx]:
        return GRID[gy][gx] + (255,)
    return BG + (255,)

rows = b"".join(b"\x00" + bytes(c for x in range(SIZE) for c in pixel(x, y)) for y in range(SIZE))
def chunk(tag, data):
    return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data))
png = (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", SIZE, SIZE, 8, 6, 0, 0, 0))
       + chunk(b"IDAT", zlib.compress(rows, 9)) + chunk(b"IEND", b""))
open(sys.argv[1], "wb").write(png)
