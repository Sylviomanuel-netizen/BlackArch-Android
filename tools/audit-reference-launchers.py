#!/usr/bin/env python3
"""Static, read-only audit of historical launchers. Does not execute shell code."""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
REFERENCE = ROOT / "reference" / "launchers"
RULES = {
    "X11_ACCESS_DISABLED": re.compile(r"\btermux-x11\b[^\n]*\s-ac(?:\s|$)"),
    "X11_PROCESS_TERMINATION": re.compile(r"\bpkill\b[^\n]*termux-x11"),
    "SOCKET_DIRECTORY_REMOVAL": re.compile(r"\brm\s+-rf\s+[^\n]*X11_HOST"),
    "ROOT_EXECUTES_TERMUX_HOME": re.compile(r"\bnohup\s+['\"]?\$LOOP\b"),
    "UNCONDITIONAL_UNMOUNT": re.compile(r"\bumount\s+['\"]?\$X11_GUEST"),
    "FIXED_BLOCK_DEVICE": re.compile(r"^DEV=/dev/block/", re.MULTILINE),
    "FIXED_GUEST_UID": re.compile(r"\bchown\s+1001:1001\b"),
}
def main():
    if not REFERENCE.is_dir():
        print("ERROR: reference/launchers directory missing", file=sys.stderr)
        return 2
    files = sorted(p for p in REFERENCE.iterdir() if p.is_file() and not p.is_symlink())
    if not files:
        print("ERROR: no regular reference files", file=sys.stderr)
        return 2
    count = 0
    for path in files:
        try:
            data = path.read_text(encoding="utf-8")
        except (OSError, UnicodeError) as exc:
            print(f"ERROR: cannot read {path.name}: {type(exc).__name__}", file=sys.stderr)
            return 2
        for rule, pattern in RULES.items():
            for match in pattern.finditer(data):
                line = data.count("\n", 0, match.start()) + 1
                print(f"{path.name}:{line}: {rule}")
                count += 1
    print(f"Scanned {len(files)} historical reference files; {count} rule matches.")
    print("Matches are review indicators, not proof of compromise.")
    return 1 if count else 0

if __name__ == "__main__":
    raise SystemExit(main())
