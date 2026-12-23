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

    source_by_id = {item["id"]: item for item in sources}
    source_id_set = set(source_ids)
    provision_id_set = set(provision_ids)

    for provision in provisions:
        pid = provision["id"]
        instrument_id = provision["instrument_id"]
        if instrument_id not in source_id_set:
            errors.append(f"{pid}: instrument_id does not resolve to a source record: {instrument_id}")

        for source_id in provision["source_ids"]:
            if source_id not in source_id_set:
                errors.append(f"{pid}: source reference does not resolve: {source_id}")

        operation = provision["legal_operation"]
        authority_id = operation["authority_source_id"]
        if operation["operation"] == "consolidated_comparison":
            if operation["effective_from"] is not None or operation["effective_from_status"] != "unknown":
                errors.append(
                    f"{pid}: a secondary consolidated comparison cannot establish "
                    "the provision's legal effective-from date"
                )
        if authority_id not in source_id_set:
            errors.append(f"{pid}: legal-operation authority does not resolve: {authority_id}")
        else:
            expected_authority_type = {
                "original_enactment": "principal_act",
                "consolidated_comparison": "secondary_consolidation",
                "insert": "amending_act",
                "substitute": "amending_act",
                "amend": "amending_act",
                "repeal": "amending_act",
                "commence": "commencement_proclamation",
                "transitional": "amending_act",
            }[operation["operation"]]
            actual_type = source_by_id[authority_id]["instrument_type"]
            if actual_type != expected_authority_type:
                errors.append(
                    f"{pid}: {operation['operation']} authority must be "
                    f"{expected_authority_type}, not {actual_type}"
                )

        temporal = provision["temporal_status"]
        operation_date = operation["effective_from"]
        temporal_date = temporal["effective_from"]
        if temporal_date != operation_date:
            errors.append(f"{pid}: temporal effective_from differs from legal-operation effective_from")

        start_status = temporal["effective_from_status"]
        if temporal_date is None and start_status not in ("unknown", "not_applicable"):
            errors.append(f"{pid}: null effective_from must be marked unknown or not_applicable")
        if temporal_date is not None and start_status != "known":
            errors.append(f"{pid}: a dated effective_from must be marked known")

        end_date = temporal["effective_to"]
        end_status = temporal["effective_to_status"]
        if end_date is None and end_status != "not_established":
            errors.append(f"{pid}: null effective_to must be marked not_established")
        if end_date is not None and end_status != "known":
            errors.append(f"{pid}: a dated effective_to must be marked known")
        if temporal_date is not None and end_date is not None and end_date <= temporal_date:
            errors.append(f"{pid}: effective_to must be later than effective_from")

        provision_events = [event for event in events if event["provision_id"] == pid]
        commencement_events = [
            event for event in provision_events
            if event["event_type"] in ("commencement", "publication_commencement")
        ]
        if temporal_date is None and commencement_events:
            errors.append(f"{pid}: unknown commencement date must not have a commencement event")
        if temporal_date is not None:
            if len(commencement_events) != 1:
                errors.append(f"{pid}: a known effective_from must have exactly one commencement event")
            elif commencement_events[0]["effective_on"] != temporal_date:
                errors.append(f"{pid}: commencement event date differs from effective_from")

    for event in events:
        eid = event["id"]
        if event["provision_id"] not in provision_id_set:
            errors.append(f"{eid}: provision reference does not resolve: {event['provision_id']}")

        authority_id = event["authority_source_id"]
        enacted_id = event["enacted_source_id"]
        for key, source_id in (("authority_source_id", authority_id), ("enacted_source_id", enacted_id)):
            if source_id not in source_id_set:
                errors.append(f"{eid}: {key} does not resolve: {source_id}")

        if authority_id in source_by_id:
            authority_type = source_by_id[authority_id]["instrument_type"]
            if event["event_type"] == "commencement" and authority_type != "commencement_proclamation":
                errors.append(f"{eid}: commencement authority must be a commencement proclamation")
            if event["event_type"] == "publication_commencement":
                if authority_type != "amending_act":
                    errors.append(f"{eid}: publication commencement authority must be an amending Act")
                elif source_by_id[authority_id]["published_on"] != event["effective_on"]:
                    errors.append(f"{eid}: publication commencement date must match the amending Act publication date")
                if enacted_id != authority_id:
                    errors.append(f"{eid}: publication commencement enacted_source_id must identify the same amending Act")
            if event["event_type"] in ("insertion", "substitution", "amendment", "repeal") and authority_type != "amending_act":
                errors.append(f"{eid}: amendment event authority must be an amending Act")

    if corpus["currentness_certified"] and any(
        item["temporal_status"]["effective_from_status"] != "known"
        or item["temporal_status"]["effective_to_status"] != "known"
        for item in provisions
    ):
        errors.append("currentness_certified cannot be true while a provision boundary is not established")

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
        default=Path(__file__).parent / "seed" / "dva-full-act-comparison.json",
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
