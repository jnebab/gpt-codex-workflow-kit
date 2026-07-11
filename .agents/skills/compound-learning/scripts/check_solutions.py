#!/usr/bin/env python3
"""Validate solution-note structure without external dependencies."""

from pathlib import Path
import sys

ROOT = Path(sys.argv[1] if len(sys.argv) > 1 else "docs/solutions")
REQUIRED = ("## Signal", "## Root cause", "## Resolution", "## Verification", "## Reuse", "## References")


def main() -> int:
    if not ROOT.exists():
        print(f"error: missing {ROOT}")
        return 1
    errors: list[str] = []
    for path in sorted(ROOT.glob("*.md")):
        if path.name == "index.md":
            continue
        text = path.read_text(encoding="utf-8")
        for heading in REQUIRED:
            if heading not in text:
                errors.append(f"{path}: missing {heading}")
        if "Status: verified" not in text and "Status: superseded" not in text:
            errors.append(f"{path}: missing valid Status metadata")
        if "Apply when:" not in text or "Do not apply when:" not in text:
            errors.append(f"{path}: missing reuse boundaries")
    if errors:
        print("\n".join(errors))
        return 1
    print(f"ok: checked solution notes in {ROOT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
