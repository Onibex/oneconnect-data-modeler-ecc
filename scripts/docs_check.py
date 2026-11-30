#!/usr/bin/env python3
# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect Data Modeler for SAP ECC.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com - see LICENSE.

"""Verify the documentation: relative links and English/Spanish parity.

    python scripts/docs_check.py

The documentation is written twice, in docs/en and docs/es, page for page.
This check fails (exit 1) when:
  - a relative link or image in a tracked Markdown file (or in llms.txt)
    points to a file that does not exist,
  - a link points to an anchor (#...) that no heading of the target page
    produces,
  - a page exists in only one of the two languages,
  - an English page and its Spanish page differ in shape: number of headings,
    table rows, links, code fences or technical names in backticks,
  - a file cannot be read as UTF-8, or no page was checked.
Links to web addresses (http, https, mailto) are not followed here.
"""

from __future__ import annotations

import collections
import re
import subprocess
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EN, ES = ROOT / "docs" / "en", ROOT / "docs" / "es"

LINK = re.compile(r"\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)|(?:src|href)=\"([^\"]+)\"")
FENCED = re.compile(r"```.*?```", re.S)


def read(path: Path) -> str:
    return path.read_bytes().decode("utf-8-sig")


def tracked_pages() -> list[Path]:
    out = subprocess.run(
        ["git", "ls-files", "-z", "--", "*.md", "llms.txt"], cwd=ROOT, capture_output=True, check=True
    ).stdout.decode("utf-8")
    return [ROOT / p for p in out.split("\0") if p and (ROOT / p).is_file()]


def slug(heading: str) -> str:
    """The anchor GitHub generates for a heading."""
    h = re.sub(r"<[^>]+>", "", heading).strip().lower()
    h = re.sub(r"[`*_~]", "", h)
    h = "".join(c for c in h if c.isalnum() or c in " -" or unicodedata.category(c).startswith("L"))
    return h.replace(" ", "-")


def anchors(path: Path) -> set[str]:
    found: set[str] = set()
    seen: collections.Counter[str] = collections.Counter()
    for line in FENCED.sub("", read(path)).splitlines():
        m = re.match(r"#{1,6}\s+(.*)", line)
        if m:
            s = slug(m.group(1))
            found.add(s if not seen[s] else f"{s}-{seen[s]}")
            seen[s] += 1
        found.update(re.findall(r'<a (?:id|name)="([^"]+)"', line))
    return found


def check_links(pages: list[Path]) -> tuple[list[str], int]:
    problems, count = [], 0
    for page in pages:
        rel = page.relative_to(ROOT).as_posix()
        for m in LINK.finditer(FENCED.sub("", read(page))):
            target = m.group(1) or m.group(2)
            if re.match(r"(https?:|mailto:)", target):
                continue
            count += 1
            path, _, anchor = target.partition("#")
            dest = (page.parent / path).resolve() if path else page
            if not dest.exists():
                problems.append(f"{rel}: broken link {target}")
            elif anchor and dest.suffix == ".md" and anchor not in anchors(dest):
                problems.append(f"{rel}: no anchor #{anchor} in {target or rel}")
    return problems, count


def shape(path: Path) -> dict[str, int]:
    t = read(path)
    return {
        "headings": len(re.findall(r"^#{1,6} ", t, re.M)),
        "table rows": len(re.findall(r"^\|", t, re.M)),
        "links": len(re.findall(r"\]\(", t)),
        "code fences": t.count("```"),
        "technical names": len(re.findall(r"`[A-Z][A-Z0-9_/]{3,}`", t)),
    }


def check_parity() -> tuple[list[str], int]:
    en = {p.relative_to(EN).as_posix() for p in EN.rglob("*.md")}
    es = {p.relative_to(ES).as_posix() for p in ES.rglob("*.md")}
    problems = [f"docs/en/{p}: no Spanish page" for p in sorted(en - es)]
    problems += [f"docs/es/{p}: no English page" for p in sorted(es - en)]
    for p in sorted(en & es):
        a, b = shape(EN / p), shape(ES / p)
        for key in a:
            if a[key] != b[key]:
                problems.append(f"{p}: {key} differ (en {a[key]}, es {b[key]})")
    return problems, len(en & es)


def main() -> int:
    pages = tracked_pages()
    if not pages:
        print("no page checked")
        return 1
    try:
        link_problems, links = check_links(pages)
        parity_problems, pairs = check_parity()
    except UnicodeDecodeError as e:
        print(f"cannot be read as UTF-8: {e}")
        return 1
    problems = link_problems + parity_problems
    for p in problems:
        print(p)
    if problems:
        print(f"\nDocumentation check: {len(problems)} problem(s).")
        return 1
    if not pairs:
        print("no English/Spanish page pair checked")
        return 1
    print(f"Documentation OK — {links} relative links in {len(pages)} files, "
          f"{pairs} English/Spanish page pairs with the same shape")
    return 0


if __name__ == "__main__":
    sys.exit(main())
