#!/usr/bin/env python3
# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect Data Modeler for SAP ECC.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com - see LICENSE.

"""Verify that no tracked file carries system-specific or personal data.

    python scripts/content_check.py            check every tracked text file
    python scripts/content_check.py FILE ...   check only these files

The code and the documentation are meant to run in, and describe, any SAP
system. A value that only makes sense in one system (an address, a user name,
a system ID, a transport request) does not belong in them, and neither does a
personal e-mail address. This check fails (exit 1) when a file contains:
  - an IPv4 address,
  - an ABAP comparison of sy-uname, sy-sysid, sy-mandt or sy-host with a
    literal (a user name, a system ID, a client or a host fixed in the code),
  - a transport request number (<SID>K9nnnnn),
  - an e-mail address outside the onibex.com domain,
  - a URL that points to localhost, to an internal domain (.local, .corp,
    .internal, .lan) or to an explicit port,
  - in an ABAP source with the Onibex license header, a declaration name of
    SAP's include LSVARTOP (ATTR_OUTTAB_DYN, F4TAB,
    ONF4_EVENT_PARAMETERS_TYPE), which is SAP material and not Onibex code,
or when a file cannot be read as UTF-8, an explicit path does not exist, no
file was checked, or an entry in `ALLOWED` no longer matches anything (full
walk only), so the list cannot outlive the lines it was written for.
"""

from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Binary files tracked in the repository; everything else is read as text.
BINARY_SUFFIXES = {".png", ".jpg", ".jpeg", ".gif", ".ico", ".pdf", ".zip"}

RULES: dict[str, re.Pattern[str]] = {
    "ipv4-address": re.compile(
        r"(?<![\w.])(?:(?:25[0-5]|2[0-4]\d|1?\d?\d)\.){3}(?:25[0-5]|2[0-4]\d|1?\d?\d)(?![\w.])"
    ),
    "fixed-system-value": re.compile(
        r"\bsy-(?:uname|sysid|mandt|host)\s*(?:=|<>|\beq\b|\bne\b)\s*'", re.IGNORECASE
    ),
    "transport-request": re.compile(r"\b[A-Z][A-Z0-9]{2}K9\d{5}\b"),
    "e-mail-address": re.compile(
        r"\b[A-Za-z0-9._%+-]+@(?!onibex\.com\b)[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}\b"
    ),
    "internal-url": re.compile(
        r"https?://(?:localhost\b|[^\s/\"'<>)]*\.(?:local|corp|internal|lan)\b|[^\s/\"'<>)]+:\d{2,5}\b)",
        re.IGNORECASE,
    ),
}

# Rules applied only to ABAP sources that carry the Onibex license header.
ONIBEX_HEADER_MARKER = "SPDX-License-Identifier: LicenseRef-PolyForm"
ONIBEX_ABAP_RULES: dict[str, re.Pattern[str]] = {
    "sap-lsvartop-declaration": re.compile(
        r"\b(?:attr_outtab_dyn|f4tab|onf4_event_parameters_type)\b", re.IGNORECASE
    ),
}

# Lines a rule may match, by file and rule, each with the reason it is allowed.
# Keep every entry as narrow as the finding: one file and one rule, never a
# directory or a glob.
ALLOWED: dict[tuple[str, str], str] = {}


def tracked_files() -> list[Path]:
    out = subprocess.run(
        ["git", "ls-files", "-z"], cwd=ROOT, capture_output=True, check=True
    ).stdout.decode("utf-8")
    return [ROOT / p for p in out.split("\0") if p and Path(p).suffix.lower() not in BINARY_SUFFIXES]


def relative(path: Path) -> str:
    try:
        return path.resolve().relative_to(ROOT).as_posix()
    except ValueError:
        return path.as_posix()


def check_file(path: Path, used: set[tuple[str, str]]) -> list[str]:
    rel = relative(path)
    try:
        text = path.read_bytes().decode("utf-8-sig")
    except UnicodeDecodeError:
        return [f"{rel}: cannot be read as UTF-8"]
    problems = []
    lines = text.splitlines()
    rules = dict(RULES)
    if rel.endswith(".abap") and any(ONIBEX_HEADER_MARKER in line for line in lines[:5]):
        rules.update(ONIBEX_ABAP_RULES)
    for number, line in enumerate(lines, start=1):
        for rule, pattern in rules.items():
            if pattern.search(line):
                if (rel, rule) in ALLOWED:
                    used.add((rel, rule))
                else:
                    problems.append(f"{rel}:{number}: {rule}")
    return problems


def main(argv: list[str]) -> int:
    full_walk = not argv
    if full_walk:
        files = tracked_files()
    else:
        files = []
        for arg in argv:
            f = Path(arg)
            if not f.is_file():
                print(f"{arg}: no such file")
                return 1
            files.append(f)
    if not files:
        print("no file checked")
        return 1
    used: set[tuple[str, str]] = set()
    problems: list[str] = []
    for f in files:
        problems.extend(check_file(f, used))
    if full_walk:
        for rel, rule in sorted(set(ALLOWED) - used):
            problems.append(f"{rel}: ALLOWED entry for {rule} matches nothing; remove it")
    for p in problems:
        print(p)
    if problems:
        print(f"\nContent check: {len(problems)} problem(s). Replace the value with a "
              "parameter or a placeholder, or remove it.")
        return 1
    print(f"Content check OK — {len(files)} files, no addresses, fixed system values, "
          "transport requests, personal e-mail addresses, internal URLs or SAP "
          "LSVARTOP declarations in Onibex ABAP sources")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
