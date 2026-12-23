#!/usr/bin/env python3
"""Deterministic, explainable lexical search over a built DVA corpus."""

from __future__ import annotations

import argparse
import hashlib
import json
import math
import re
import sys
from datetime import date
from pathlib import Path
from typing import Any

TOKEN_RE = re.compile(r"[^\W_]+", re.UNICODE)
REFERENCE_RE = re.compile(r"\b(?:section\s*)?([0-9]+[a-z]?)\b", re.IGNORECASE)
FIELD_WEIGHTS = {"heading": 3.0, "path": 2.5, "text": 1.0}
BM25_K1 = 1.2
BM25_B = 0.75


def tokenize(value: str) -> list[str]:
    return [match.group(0).lower() for match in TOKEN_RE.finditer(value)]


def section_reference(query: str) -> str | None:
    """Recognise explicit statutory references, never incidental numbers."""
    match = re.search(
        r"(?:\b(?:sections?|ss?)\s*|§\s*)([0-9]+[a-z]?(?:\([0-9]+[a-z]?\)|\([a-z]\))*)",
        query,
        re.IGNORECASE,
    )
    if match:
        return match.group(1).lower()
    bare = re.fullmatch(r"\s*([0-9]+[a-z]?(?:\([0-9]+[a-z]?\)|\([a-z]\))*)\s*", query, re.IGNORECASE)
    return bare.group(1).lower() if bare else None


def provision_reference_labels(provision: dict[str, Any]) -> set[str]:
    labels: set[str] = set()
    for segment in provision.get("provision_path", []):
        match = re.match(r"\s*([0-9]+[a-z]?(?:\([0-9]+[a-z]?\)|\([a-z]\))*)", segment, re.IGNORECASE)
        if match:
            labels.add(match.group(1).lower())
    return labels


def temporal_decision(provision: dict[str, Any], as_of: str | None) -> tuple[bool, str | None]:
    if as_of is None:
        return True, None
    query_date = date.fromisoformat(as_of)
    temporal = provision["temporal_status"]
    start = temporal["effective_from"]
    end = temporal["effective_to"]
    if start is None:
        return True, "Effective-from date is unknown; historical applicability cannot be determined."
    if query_date < date.fromisoformat(start):
        return False, None
    if end is None:
        return True, "Effective-to boundary is not established; retrieval does not confirm that this version remained in force on the requested date."
    if query_date >= date.fromisoformat(end):
        return False, None
    return True, None


def validate_pair(corpus: dict[str, Any], index: dict[str, Any]) -> None:
    """Reject stale or mismatched corpus/index pairs before retrieval."""
    if index.get("index_format_version") != "1.0.0":
        raise ValueError("unsupported search-index format version")
    if index.get("corpus_version") != corpus.get("corpus_version"):
        raise ValueError("search index and corpus versions do not match")
    provisions = {item["id"]: item for item in corpus["provisions"]}
    documents_list = index["documents"]
    documents = {item["id"]: item for item in documents_list}
    if len(documents) != len(documents_list) or set(provisions) != set(documents):
        raise ValueError("search index document set does not match corpus provisions")
    for token, entries in index["postings"].items():
        if not token or token != token.lower():
            raise ValueError("search index contains a non-canonical token")
        for entry in entries:
            if entry["document_id"] not in provisions:
                raise ValueError(f"search index posting references missing provision: {entry['document_id']}")
            if entry["field"] not in FIELD_WEIGHTS:
                raise ValueError(f"search index contains unsupported field: {entry['field']}")
            frequency = entry["frequency"]
            if not isinstance(frequency, int) or isinstance(frequency, bool) or frequency < 1:
                raise ValueError("search index posting frequency must be a positive integer")
    # Treat the index as a deterministic projection of corpus text, not as
    # independently trusted input. This catches omitted, duplicated, inflated,
    # stale and fabricated postings before they can affect ranking.
    expected_postings: dict[str, list[dict[str, Any]]] = {}
    for provision in provisions.values():
        fields = {
            "heading": provision["heading"],
            "path": " ".join(provision["provision_path"]),
            "text": provision["text"],
        }
        for field_name, field_value in fields.items():
            frequencies: dict[str, int] = {}
            for token in tokenize(field_value):
                frequencies[token] = frequencies.get(token, 0) + 1
            for token, frequency in frequencies.items():
                expected_postings.setdefault(token, []).append({
                    "document_id": provision["id"],
                    "field": field_name,
                    "frequency": frequency,
                })
    expected_postings = {
        token: sorted(entries, key=lambda item: (item["document_id"], item["field"]))
        for token, entries in sorted(expected_postings.items())
    }
    actual_postings = {
        token: sorted(entries, key=lambda item: (item["document_id"], item["field"]))
        for token, entries in sorted(index["postings"].items())
    }
    if actual_postings != expected_postings:
        raise ValueError("search index postings do not match corpus-derived token frequencies")

    for pid, provision in provisions.items():
        document = documents[pid]
        digest = hashlib.sha256(provision["text"].encode("utf-8")).hexdigest()
        if document["text_sha256"] != digest:
            raise ValueError(f"search index text hash does not match corpus provision: {pid}")
        if document["logical_id"] != provision["logical_id"]:
            raise ValueError(f"search index logical ID does not match corpus provision: {pid}")
        if document["legal_review_status"] != provision["legal_review_status"]:
            raise ValueError(f"search index legal-review status does not match corpus provision: {pid}")
        if document["temporal_status"] != provision["temporal_status"]:
            raise ValueError(f"search index temporal status does not match corpus provision: {pid}")


def search(corpus: dict[str, Any], index: dict[str, Any], request: dict[str, Any]) -> dict[str, Any]:
    validate_pair(corpus, index)
    if request.get("contract_version") != "1.0.0":
        raise ValueError("unsupported search contract version")
    request_id = request.get("request_id")
    if not isinstance(request_id, str) or not 1 <= len(request_id) <= 128:
        raise ValueError("request_id must be a string from 1 to 128 characters")
    query = request.get("query", "")
    if not isinstance(query, str) or not query.strip() or len(query) > 2000:
        raise ValueError("query must contain 1 to 2000 characters")
    limit = request.get("limit", 10)
    if not isinstance(limit, int) or isinstance(limit, bool) or not 1 <= limit <= 50:
        raise ValueError("limit must be an integer from 1 to 50")
    as_of = request.get("as_of")
    if as_of is not None:
        if not isinstance(as_of, str):
            raise ValueError("as_of must be an ISO date string")
        if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", as_of):
            raise ValueError("as_of must use YYYY-MM-DD format")
        try:
            parsed_as_of = date.fromisoformat(as_of)
        except ValueError as exc:
            raise ValueError("as_of must be a valid calendar date") from exc
        if parsed_as_of.isoformat() != as_of:
            raise ValueError("as_of must use canonical YYYY-MM-DD format")

    provisions = {item["id"]: item for item in corpus["provisions"]}
    query_tokens = list(dict.fromkeys(tokenize(query)))
    reference = section_reference(query)
    scores: dict[str, float] = {}
    matched: dict[str, set[str]] = {}
    explanations: dict[str, list[str]] = {}

    # BM25F-style scoring discounts common terms and normalises by field length.
    fields = ("heading", "path", "text")
    lengths: dict[str, dict[str, int]] = {}
    for pid, provision in provisions.items():
        lengths[pid] = {
            "heading": len(tokenize(provision["heading"])),
            "path": len(tokenize(" ".join(provision["provision_path"]))),
            "text": len(tokenize(provision["text"])),
        }
    average_lengths = {
        field: sum(lengths[pid][field] for pid in provisions) / max(len(provisions), 1)
        for field in fields
    }
    document_frequency = {
        (token, field): sum(1 for posting in index["postings"].get(token, []) if posting["field"] == field)
        for token in query_tokens for field in fields
    }

    for token in query_tokens:
        for posting in index["postings"].get(token, []):
            pid = posting["document_id"]
            if pid not in provisions:
                raise ValueError(f"index references missing provision: {pid}")
            field = posting["field"]
            df = document_frequency[(token, field)]
            if not df:
                continue
            count = len(provisions)
            inverse_frequency = math.log(1.0 + (count - df + 0.5) / (df + 0.5))
            average = average_lengths[field]
            length = lengths[pid][field]
            normaliser = BM25_K1 * (1.0 - BM25_B + BM25_B * length / average) if average else BM25_K1
            tf = posting["frequency"]
            contribution = FIELD_WEIGHTS[field] * inverse_frequency * (tf * (BM25_K1 + 1.0)) / (tf + normaliser)
            scores[pid] = scores.get(pid, 0.0) + contribution
            matched.setdefault(pid, set()).add(field)
            explanations.setdefault(pid, []).append(f"bm25:{field}:{token} (+{contribution:.6f})")

    if reference:
        for pid, provision in provisions.items():
            if "(" in reference:
                exact_reference = reference in provision_reference_labels(provision)
            else:
                exact_reference = provision["logical_id"].lower().endswith(f"-s{reference}")
            if exact_reference:
                scores[pid] = scores.get(pid, 0.0) + 100.0
                matched.setdefault(pid, set()).add("path")
                explanations.setdefault(pid, []).append("exact-section-reference (+100.00)")

    query_phrase = " ".join(query_tokens)
    for pid, provision in provisions.items():
        heading = " ".join(tokenize(provision["heading"]))
        if query_phrase and query_phrase == heading:
            scores[pid] = scores.get(pid, 0.0) + 20.0
            matched.setdefault(pid, set()).add("heading")
            explanations.setdefault(pid, []).append("exact-heading (+20.00)")
    warnings: list[str] = []
    if corpus.get("corpus_status") != "production":
        warnings.append("Experimental corpus: records are not cleared for production legal use.")
    if corpus.get("legal_review_status") != "approved":
        warnings.append("Independent legal review is outstanding.")
    if not corpus.get("currentness_certified", False):
        warnings.append("Corpus currentness is not certified.")
    if as_of is not None:
        warnings.append("Historical date is a retrieval constraint, not a legal opinion on applicability.")

    results = []
    for pid, score in scores.items():
        provision = provisions[pid]
        include, temporal_warning = temporal_decision(provision, as_of)
        if not include:
            continue
        if temporal_warning:
            warnings.append(f"{provision['logical_id']}: {temporal_warning}")
        results.append({
            "provision_id": pid,
            "logical_id": provision["logical_id"],
            "score": round(score, 6),
            "matched_fields": sorted(matched[pid]),
            "legal_review_status": provision["legal_review_status"],
            "temporal_status": provision["temporal_status"],
            "explanation": explanations[pid],
        })

    results.sort(key=lambda item: (-item["score"], item["provision_id"]))
    return {
        "contract_version": "1.0.0",
        "request_id": request_id,
        "corpus_version": corpus["corpus_version"],
        "results": results[:limit],
        "warnings": sorted(set(warnings)),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--corpus", type=Path, default=Path("assistant/corpus/build/corpus.json"))
    parser.add_argument("--index", type=Path, default=Path("assistant/corpus/build/search-index.json"))
    parser.add_argument("--request", type=Path, help="JSON request file; stdin is used when omitted")
    args = parser.parse_args()
    try:
        corpus = json.loads(args.corpus.read_text(encoding="utf-8"))
        index = json.loads(args.index.read_text(encoding="utf-8"))
        raw_request = args.request.read_text(encoding="utf-8") if args.request else sys.stdin.read()
        request = json.loads(raw_request)
        response = search(corpus, index, request)
    except (OSError, json.JSONDecodeError, ValueError, KeyError) as exc:
        print(f"Search failed: {exc}", file=sys.stderr)
        return 2
    print(json.dumps(response, ensure_ascii=False, sort_keys=True, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
