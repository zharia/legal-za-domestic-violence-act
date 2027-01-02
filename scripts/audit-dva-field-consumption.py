#!/usr/bin/env python3
"""Heuristic inventory of active DVA-only structure-field consumers.

This is a review aid, not a proof of semantic completeness. It follows imports
from DomesticViolenceActCore, inventories structure fields, and reports fields
with no visible field-projection use in the reachable DVAActOnly source set.
A candidate must be manually reviewed; constructor use, pattern matching,
generated projections, and cross-module name ambiguity can defeat lexical
heuristics.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CORE = ROOT / "DomesticViolenceActCore.lean"
DVA_ROOT = ROOT / "DVAActOnly"
IMPORT_RE = re.compile(r"^\s*import\s+(DVAActOnly(?:\.[A-Za-z0-9_']+)+)\s*$", re.M)
STRUCTURE_RE = re.compile(r"^structure\s+([A-Za-z_][A-Za-z0-9_']*)\b[^\n]*\bwhere\s*$", re.M)
FIELD_RE = re.compile(r"^\s{2,}([A-Za-z_][A-Za-z0-9_']*)\s*:", re.M)


def strip_comments_and_strings(source: str) -> str:
    """Blank comments/strings while preserving newlines and character offsets."""
    out = list(source)
    i = 0
    n = len(source)
    block_depth = 0
    in_string = False
    while i < n:
        if block_depth:
            if source.startswith("/-", i):
                block_depth += 1
                out[i:i + 2] = "  "
                i += 2
            elif source.startswith("-/", i):
                block_depth -= 1
                out[i:i + 2] = "  "
                i += 2
            else:
                if source[i] != "\n":
                    out[i] = " "
                i += 1
        elif in_string:
            if source[i] == "\\":
                if i + 1 < n:
                    if source[i] != "\n":
                        out[i] = " "
                    if source[i + 1] != "\n":
                        out[i + 1] = " "
                    i += 2
                else:
                    out[i] = " "
                    i += 1
            elif source[i] == '"':
                out[i] = " "
                in_string = False
                i += 1
            else:
                if source[i] != "\n":
                    out[i] = " "
                i += 1
        elif source.startswith("/-", i):
            block_depth = 1
            out[i:i + 2] = "  "
            i += 2
        elif source.startswith("--", i):
            while i < n and source[i] != "\n":
                out[i] = " "
                i += 1
        elif source[i] == '"':
            in_string = True
            out[i] = " "
            i += 1
        else:
            i += 1
    return "".join(out)


def module_path(module: str) -> Path:
    return ROOT.joinpath(*module.split(".")).with_suffix(".lean")


def active_modules() -> tuple[set[Path], list[str]]:
    if not CORE.is_file():
        raise FileNotFoundError(CORE)
    queue = IMPORT_RE.findall(strip_comments_and_strings(CORE.read_text(encoding="utf-8")))
    reached: set[Path] = set()
    missing: list[str] = []
    while queue:
        module = queue.pop()
        path = module_path(module)
        if path in reached:
            continue
        if not path.is_file():
            missing.append(module)
            continue
        reached.add(path)
        source = strip_comments_and_strings(path.read_text(encoding="utf-8"))
        queue.extend(IMPORT_RE.findall(source))
    return reached, sorted(set(missing))


def structures_and_fields(path: Path, source: str) -> list[dict[str, object]]:
    clean = strip_comments_and_strings(source)
    lines = clean.splitlines()
    found: list[dict[str, object]] = []
    i = 0
    while i < len(lines):
        match = re.match(r"^structure\s+([A-Za-z_][A-Za-z0-9_']*)\b.*\bwhere\s*$", lines[i])
        if not match:
            i += 1
            continue
        structure_name = match.group(1)
        i += 1
        while i < len(lines):
            line = lines[i]
            if line.strip() and not line[0].isspace():
                break
            field = re.match(r"^\s{2,}([A-Za-z_][A-Za-z0-9_']*)\s*:", line)
            if field:
                found.append({
                    "structure": structure_name,
                    "field": field.group(1),
                    "path": path.relative_to(ROOT).as_posix() if path.is_absolute() else path.as_posix(),
                    "line": i + 1,
                })
            i += 1
    return found


def self_test() -> None:
    sample = '''/- outer comment
      /- nested comment -/
    -/
structure Sample where
  consumed : Nat
  unused : Prop

def usesField (x : Sample) : Nat := x.consumed

def stringIsNotUse : String := ".unused"
'''
    fields = structures_and_fields(Path("Sample.lean"), sample)
    assert [x["field"] for x in fields] == ["consumed", "unused"]
    clean = strip_comments_and_strings(sample)
    assert len(re.findall(r"\.\s*consumed\b", clean)) == 1
    assert len(re.findall(r"\.\s*unused\b", clean)) == 0
    print("self-test: passed (nested comments, strings, structure fields, projection use)")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--json", action="store_true", help="emit machine-readable report")
    args = parser.parse_args()
    if args.self_test:
        self_test()
        return 0

    reached, missing = active_modules()
    tracked = set(DVA_ROOT.rglob("*.lean"))
    reachable_dva = {p for p in reached if p.is_relative_to(DVA_ROOT)}
    orphans = sorted(p.relative_to(ROOT).as_posix() for p in tracked - reachable_dva)

    sources = {p: strip_comments_and_strings(p.read_text(encoding="utf-8")) for p in reached}
    fields: list[dict[str, object]] = []
    for path, source in sources.items():
        fields.extend(structures_and_fields(path, source))

    name_counts = Counter(str(item["field"]) for item in fields)
    accessor_uses: Counter[str] = Counter()
    for source in sources.values():
        accessor_uses.update(re.findall(r"\.\s*([A-Za-z_][A-Za-z0-9_']*)\b", source))

    candidates = []
    ambiguous = []
    for item in fields:
        name = str(item["field"])
        if name_counts[name] > 1:
            if accessor_uses[name] == 0:
                ambiguous.append(item)
        elif accessor_uses[name] == 0:
            candidates.append(item)

    report = {
        "reachable_dva_modules": len(reachable_dva),
        "tracked_dva_modules": len(tracked),
        "orphan_dva_modules": orphans,
        "missing_imports": missing,
        "structures": len({(x["path"], x["structure"]) for x in fields}),
        "structure_fields": len(fields),
        "unique_name_fields_without_visible_projection_use": candidates,
        "ambiguous_name_fields_without_visible_projection_use": ambiguous,
        "limitations": [
            "Lexical projection-use scan only; not a Lean elaborator or proof of semantic consumption.",
            "Every candidate requires manual review across the full import graph.",
            "Constructor/pattern use and generated declarations may not appear as explicit field projections.",
            "Duplicate field names are separated as ambiguous to avoid false attribution.",
        ],
    }
    if args.json:
        print(json.dumps(report, indent=2, sort_keys=True))
    else:
        print("DVA-only field-consumption triage (heuristic; non-gating)")
        print(f"Reachability: {len(reachable_dva)}/{len(tracked)} tracked DVAActOnly modules")
        print(f"Structures: {report['structures']}; fields: {len(fields)}")
        print(f"Orphan modules: {len(orphans)}; missing imports: {len(missing)}")
        print(f"Unique-name fields with no visible projection use: {len(candidates)}")
        for item in candidates:
            print(f"  {item['path']}:{item['line']} {item['structure']}.{item['field']}")
        print(f"Ambiguous-name fields with no visible projection use: {len(ambiguous)}")
        for item in ambiguous:
            print(f"  {item['path']}:{item['line']} {item['structure']}.{item['field']}")
        print("NOTE: candidates are review leads, not confirmed defects.")
    return 0 if not missing else 2


if __name__ == "__main__":
    sys.exit(main())
