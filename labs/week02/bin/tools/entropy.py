#!/usr/bin/env python3
"""entropy.py FILE...  Shannon entropy of each file in bits per byte (0 = one repeated byte,
8 = every byte value equally likely). Text sits around 4-5; compressed or encrypted data near 8."""
import math
import sys
from collections import Counter

if len(sys.argv) < 2:
    sys.exit("usage: entropy.py FILE...")
for name in sys.argv[1:]:
    data = open(name, "rb").read()
    if not data:
        print(f"{name:28} {0:7d} bytes  entropy 0.00")
        continue
    n = len(data)
    h = -sum(c / n * math.log2(c / n) for c in Counter(data).values())
    print(f"{name:28} {n:7d} bytes  entropy {h:4.2f}  " + "#" * round(h * 4))
