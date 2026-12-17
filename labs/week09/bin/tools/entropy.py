#!/usr/bin/env python3
"""entropy.py [--blocks N] FILE...
Shannon entropy in bits per byte (0 = one repeated byte, 8 = every byte value equally likely).
Text sits around 4-5; machine code around 5-6.5; compressed or encrypted data near 8.
--blocks N also prints the entropy of every N-byte block, so you can see where the packed part is."""
import math
import sys
from collections import Counter


def entropy(data):
    n = len(data)
    return -sum(c / n * math.log2(c / n) for c in Counter(data).values()) if n else 0.0


args = sys.argv[1:]
block = 0
if args[:1] == ["--blocks"]:
    if len(args) < 3 or not args[1].isdigit() or int(args[1]) < 16:
        sys.exit("usage: entropy.py [--blocks N] FILE...   (N at least 16)")
    block, args = int(args[1]), args[2:]
if not args:
    sys.exit("usage: entropy.py [--blocks N] FILE...")
for name in args:
    data = open(name, "rb").read()
    h = entropy(data)
    print(f"{name:28} {len(data):7d} bytes  entropy {h:4.2f}  " + "#" * round(h * 4))
    if block:
        for off in range(0, len(data), block):
            b = data[off:off + block]
            h = entropy(b)
            print(f"  0x{off:06x}  {h:4.2f}  " + "#" * round(h * 4))
