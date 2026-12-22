#!/usr/bin/env python3
"""Validate the browser-local DVA assistant corpus and its cross-record links."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

from jsonschema import Draft202012Validator, FormatChecker


def _duplicates(values: list[str]) -> set[str]:
    seen: set[str] = set()
    duplicate: set[str] = set()
    for value in values:
        if value in seen:
            duplicate.add(value)
        seen.add(value)
    return duplicate


def validate_data(schema: dict[str, Any], corpus: dict[str, Any]) -> list[str]:
    """Return all schema and semantic-integrity errors; an empty list means valid."""
    errors: list[str] = []
    Draft202012Validator.check_schema(schema)
    validator = Draft202012Validator(schema, format_checker=FormatChecker())
    for error in sorted(
        validator.iter_errors(corpus),
        key=lambda item: tuple(str(part) for part in item.absolute_path),
    ):
        path = ".".join(str(part) for part in error.absolute_path) or "<root>"
        errors.append(f"{path}: {error.message}")

    if errors:
        return errors

    sources = corpus["sources"]
    provisions = corpus["provisions"]
    events = corpus["legal_events"]

    source_ids = [item["id"] for item in sources]
    provision_ids = [item["id"] for item in provisions]
    event_ids = [item["id"] for item in events]

    for label, values in (
        ("source", source_ids),
        ("provision", provision_ids),
        ("legal event", event_ids),
    ):
        for duplicate in sorted(_duplicates(values)):
            errors.append(f"duplicate {label} id: {duplicate}")

    source_id_set = set(source_ids)
    provision_id_set = set(provision_ids)

    for provision in provisions:
        pid = provision["id"]
        if provision["instrument_id"] not in source_id_set:
            errors.append(
                f"{pid}: instrument_id does not resolve to a source record: "
                f"{provision['instrument_id']}"
            )
        for source_id in provision["source_ids"]:
            if source_id not in source_id_set:
                errors.append(f"{pid}: source reference does not resolve: {source_id}")
        authority_id = provision["legal_operation"]["authority_source_id"]
        if authority_id not in source_id_set:
            errors.append(f"{pid}: legal-operation authority does not resolve: {authority_id}")

        temporal = provision["temporal_status"]
        operation_date = provision["legal_operation"]["effective_from"]
        if temporal["effective_from"] != operation_date:
            errors.append(f"{pid}: temporal effective_from differs from legal-operation effective_from")
        if temporal["effective_to"] is None and temporal["effective_to_status"] != "not_established":
            errors.append(f"{pid}: null effective_to must be marked not_established")
        if temporal["effective_to"] is not None and temporal["effective_to_status"] != "known":
            errors.append(f"{pid}: a dated effective_to must be marked known")

    for event in events:
        eid = event["id"]
        if event["provision_id"] not in provision_id_set:
            errors.append(f"{eid}: provision reference does not resolve: {event['provision_id']}")
        for key in ("authority_source_id", "enacted_source_id"):
            if event[key] not in source_id_set:
                errors.append(f"{eid}: {key} does not resolve: {event[key]}")

    if corpus["currentness_certified"] and any(
        item["temporal_status"]["effective_to_status"] == "not_established"
        for item in provisions
    ):
        errors.append("currentness_certified cannot be true while a provision end-date is not established")

    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--schema",
        type=Path,
        default=Path(__file__).parent / "schema" / "corpus.schema.json",
    )
    parser.add_argument(
        "--corpus",
        type=Path,
        default=Path(__file__).parent / "seed" / "dva-inserted-provisions.json",
    )
    args = parser.parse_args()

    try:
        schema = json.loads(args.schema.read_text(encoding="utf-8"))
        corpus = json.loads(args.corpus.read_text(encoding="utf-8"))
        errors = validate_data(schema, corpus)
    except (OSError, json.JSONDecodeError, ValueError) as exc:
        print(f"Corpus validation could not run: {exc}", file=sys.stderr)
        return 2

    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        return 1

    print(
        "Corpus valid: "
        f"{len(corpus['sources'])} sources, "
        f"{len(corpus['provisions'])} provisions, "
        f"{len(corpus['legal_events'])} legal events. "
        "Schema and referential-integrity checks passed."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
