#!/usr/bin/env python3
"""Compare Python and JavaScript search responses as JSON values."""
import json
import sys
from pathlib import Path

if len(sys.argv) != 3:
    raise SystemExit("usage: compare_parity.py PYTHON_OUTPUT JAVASCRIPT_OUTPUT")
left = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
right = json.loads(Path(sys.argv[2]).read_text(encoding="utf-8"))
if left != right:
    print("Cross-runtime search responses differ.", file=sys.stderr)
    for index, (a, b) in enumerate(zip(left, right)):
        if a != b:
            print(f"First differing response at fixture request {index}:", file=sys.stderr)
            print("Python:", json.dumps(a, ensure_ascii=False, sort_keys=True, indent=2), file=sys.stderr)
            print("JavaScript:", json.dumps(b, ensure_ascii=False, sort_keys=True, indent=2), file=sys.stderr)
            break
    raise SystemExit(1)
print(f"Cross-runtime parity passed for {len(left)} shared requests.")
