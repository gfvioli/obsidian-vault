#!/usr/bin/env python3
"""Vault health check: broken wiki links, orphans, YAML, footnotes, References/Up sections.

Usage: python3 check_vault.py [--vault PATH]
Exit code 1 if any problem is found.
"""
import argparse
import os
import re
import sys
from pathlib import Path

try:
    import yaml
except ImportError:  # pragma: no cover
    yaml = None

SKIP_DIRS = {".obsidian", ".git", "templates", "skills", ".trash"}
# Folders whose notes must have an **Up:** link and a ## References section
STRICT_DIRS = {"01-zettelkasten", "02-maps", "03-sources", "05-projects"}
PLACEHOLDER_LINKS = {"link", "links", ""}

WIKILINK = re.compile(r"\[\[([^\]]+)\]\]")
INLINE_CODE = re.compile(r"`[^`\n]*`")
FENCED = re.compile(r"```.*?```", re.S)
FN_USE = re.compile(r"\[\^([\w-]+)\](?!:)")
FN_DEF = re.compile(r"^\[\^([\w-]+)\]:", re.M)


def default_vault() -> Path:
    env = os.environ.get("OBSIDIAN_VAULT_PATH")
    if env:
        return Path(env).expanduser()
    # scripts/ -> second-brain-notes/ -> skills/ -> vault (resolve follows the pi symlink)
    return Path(__file__).resolve().parents[3]


def notes(vault: Path):
    for p in sorted(vault.rglob("*.md")):
        rel = p.relative_to(vault)
        if rel.parts and rel.parts[0] in SKIP_DIRS:
            continue
        yield p, rel


def strip_code(text: str) -> str:
    return INLINE_CODE.sub("", FENCED.sub("", text))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--vault", type=Path, default=default_vault())
    args = ap.parse_args()
    vault = args.vault.expanduser().resolve()

    all_notes = list(notes(vault))
    names = {p.stem for p, _ in all_notes}
    # non-markdown Obsidian files that can be linked (e.g. "Review Queue.base")
    names |= {p.name for p in vault.iterdir() if p.is_file() and p.suffix in {".base", ".canvas"}}

    problems = []
    incoming = {n: 0 for n in names}

    for p, rel in all_notes:
        text = p.read_text(encoding="utf-8")

        # YAML frontmatter
        if text.startswith("---"):
            try:
                fm = text.split("---", 2)[1]
                if yaml:
                    yaml.safe_load(fm)
            except Exception as e:  # noqa: BLE001
                problems.append(f"YAML      {rel}: {e}")
        else:
            problems.append(f"NO-FM     {rel}: missing frontmatter")

        # wiki links
        for target in WIKILINK.findall(strip_code(text)):
            name = target.split("|")[0].split("#")[0].strip()
            if name in PLACEHOLDER_LINKS:
                continue
            if name not in names:
                problems.append(f"BROKEN    {rel}: [[{target}]]")
            elif name != p.stem:
                incoming[name] = incoming.get(name, 0) + 1

        # footnotes
        used, defined = set(FN_USE.findall(strip_code(text))), set(FN_DEF.findall(text))
        for k in sorted(used - defined):
            problems.append(f"FOOTNOTE  {rel}: [^{k}] used but not defined")
        for k in sorted(defined - used):
            problems.append(f"FOOTNOTE  {rel}: [^{k}] defined but never used")

        # structure
        if rel.parts[0] in STRICT_DIRS:
            if text.count("\n## References") != 1:
                problems.append(f"REFS      {rel}: needs exactly one '## References' section")
            if "**Up:**" not in text:
                problems.append(f"UP        {rel}: missing '**Up:**' link")

    for name, count in sorted(incoming.items()):
        if count == 0 and name != "Home":
            problems.append(f"ORPHAN    {name}: no incoming links")

    for line in problems:
        print(line)
    print(f"\nchecked {len(all_notes)} notes in {vault}: {len(problems)} problem(s)")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
