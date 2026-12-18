#!/usr/bin/env python3
"""Reconstruct the complete PSP Turing Panel source from GitHub-safe text segments."""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "source"
OUTPUT = ROOT / "main.py"
EXPECTED_PARTS = 10

def main() -> int:
    parts = sorted(SOURCE.glob("main_part_*.txt"))
    if len(parts) != EXPECTED_PARTS:
        print(f"Expected {EXPECTED_PARTS} source parts, found {len(parts)} in {SOURCE}", file=sys.stderr)
        return 2
    expected = [f"main_part_{i:03d}.txt" for i in range(1, EXPECTED_PARTS + 1)]
    actual = [p.name for p in parts]
    if actual != expected:
        print("Source parts are missing or out of sequence:", actual, file=sys.stderr)
        return 2
    chunks = []
    for part in parts:
        try:
            chunks.append(part.read_text(encoding="utf-8"))
        except OSError as exc:
            print(f"Cannot read {part}: {exc}", file=sys.stderr)
            return 2
    source = "\n".join(chunks)
    try:
        compile(source, str(OUTPUT), "exec")
    except SyntaxError as exc:
        print(f"Reconstructed source has a syntax error: {exc}", file=sys.stderr)
        return 3
    OUTPUT.write_text(source, encoding="utf-8", newline="\n")
    print(f"Created {OUTPUT.name} ({len(source.splitlines())} lines, {len(source.encode('utf-8')):,} bytes).")
    print("Syntax check passed. You can now run Instalar.bat.")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
