#!/usr/bin/env python3
"""Print one function from a saved m2c draft: tools/draftfn.py draft.c func [func...]"""
import re
import sys

src = open(sys.argv[1]).read()
for name in sys.argv[2:]:
    m = re.search(r"^[^\n]*\b" + re.escape(name) + r"\([^\n]*\) \{\n.*?^\}\n", src, re.S | re.M)
    print(m.group(0) if m else f"/* {name}: not found */")
