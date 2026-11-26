#!/usr/bin/env python3
"""Print one function from a saved m2c draft: tools/draftfn.py draft.c func [func...]"""
import re
import sys

lines = open(sys.argv[1]).read().splitlines()
for name in sys.argv[2:]:
    start = next((i for i, l in enumerate(lines)
                  if re.match(r"^\S.*\b" + re.escape(name) + r"\(.*\) \{$", l)), None)
    if start is None:
        print(f"/* {name}: not found */")
        continue
    end = next(i for i in range(start, len(lines)) if lines[i] == "}")
    print("\n".join(lines[start:end + 1]))
