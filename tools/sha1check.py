#!/usr/bin/env python3
"""Check a built image's SHA1, printing what `shasum -c` prints (`<file>: OK` or `<file>: FAILED`).

    tools/sha1check.py SHA1 FILE

Portable stand-in for `shasum -a 1 -c` (a Perl tool many Linux systems lack); exit status 1 on a
mismatch, so ninja stops.
"""
import hashlib
import sys

want, path = sys.argv[1].lower(), sys.argv[2]
got = hashlib.sha1(open(path, "rb").read()).hexdigest()
print(f"{path}: {'OK' if got == want else 'FAILED'}")
if got != want:
    print(f"{path}: SHA1 {got}, expected {want}", file=sys.stderr)
    sys.exit(1)
