#!/usr/bin/env python3
"""Resolve exact provision text and its canonical source/event provenance."""

from __future__ import annotations

from typing import Any


def validate_provenance(corpus: dict[str, Any]) -> None:
    sources_list = corpus.get("sources")
    provisions_list = corpus.get("provisions")
    events = corpus.get("legal_events")
    if not isinstance(sources_list, list) or not isinstance(provisions_list, list) or not isinstance(events, list):
        raise ValueError("corpus provenance collections are invalid")
    sources = {item["id"]: item for item in sources_list}
    provisions = {item["id"]: item for item in provisions_list}
    if len(sources) != len(sources_list):
        raise ValueError("corpus contains duplicate source IDs")
    if len(provisions) != len(provisions_list):
        raise ValueError("corpus contains duplicate provision IDs")
    for provision in provisions.values():
        if provision.get("instrument_id") not in sources:
            raise ValueError(f"provision references missing instrument source: {provision['id']}")
        source_ids = provision.get("source_ids")
        if not isinstance(source_ids, list) or not source_ids or any(source_id not in sources for source_id in source_ids):
            raise ValueError(f"provision references missing provenance source: {provision['id']}")
        authority_id = provision.get("legal_operation", {}).get("authority_source_id")
        if authority_id not in sources:
            raise ValueError(f"provision references missing legal-operation authority: {provision['id']}")
    event_ids: set[str] = set()
    for event in events:
        if event["id"] in event_ids:
            raise ValueError("corpus contains duplicate legal-event IDs")
        event_ids.add(event["id"])
        if event["provision_id"] not in provisions or event["authority_source_id"] not in sources or event["enacted_source_id"] not in sources:
            raise ValueError(f"legal event contains a dangling provision or source reference: {event['id']}")


def resolve_provision(corpus: dict[str, Any], provision_id: str) -> dict[str, Any]:
    validate_provenance(corpus)
    if not isinstance(provision_id, str) or not provision_id:
        raise ValueError("provision_id must be a non-empty string")
    provisions = {item["id"]: item for item in corpus["provisions"]}
    if provision_id not in provisions:
        raise KeyError(f"unknown provision_id: {provision_id}")
    provision = provisions[provision_id]
    sources_by_id = {source["id"]: source for source in corpus["sources"]}
    return {
        "corpus_version": corpus["corpus_version"],
        "provision": provision,
        "sources": [sources_by_id[source_id] for source_id in provision["source_ids"]],
        "legal_events": [event for event in corpus["legal_events"] if event["provision_id"] == provision_id],
    }
