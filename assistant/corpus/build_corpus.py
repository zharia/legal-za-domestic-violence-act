#!/usr/bin/env python3
"""Build canonical corpus, deterministic lexical index, and integrity manifest."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parent))
from validate_corpus import validate_data

BUILD_VERSION = "1.0.0"
TOKEN_RE = re.compile(r"[^\W_]+", re.UNICODE)


def canonical_bytes(value: Any) -> bytes:
    return (json.dumps(value, ensure_ascii=False, sort_keys=True, indent=2) + "\n").encode("utf-8")


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def tokenize(value: str) -> list[str]:
    return [match.group(0).lower() for match in TOKEN_RE.finditer(value)]


def build_artifacts(corpus: dict[str, Any], schema: dict[str, Any], source_revision: str = "working-tree") -> dict[str, bytes]:
    errors = validate_data(schema, corpus)
    if errors:
        raise ValueError("input corpus is invalid: " + "; ".join(errors))

    built = json.loads(json.dumps(corpus, ensure_ascii=False))
    documents = []
    postings: dict[str, list[dict[str, Any]]] = {}
    for provision in sorted(built["provisions"], key=lambda item: item["id"]):
        text_hash = sha256(provision["text"].encode("utf-8"))
        provision["text_sha256"] = text_hash
        fields = {
            "heading": " ".join(tokenize(provision["heading"])),
            "path": " ".join(tokenize(" ".join(provision["provision_path"]))),
            "text": " ".join(tokenize(provision["text"])),
        }
        documents.append({
            "id": provision["id"],
            "logical_id": provision["logical_id"],
            "text_sha256": text_hash,
            "legal_review_status": provision["legal_review_status"],
            "temporal_status": provision["temporal_status"],
        })
        for field_name, field_text in fields.items():
            frequencies: dict[str, int] = {}
            for token in field_text.split():
                frequencies[token] = frequencies.get(token, 0) + 1
            for token, frequency in frequencies.items():
                postings.setdefault(token, []).append({
                    "document_id": provision["id"],
                    "field": field_name,
                    "frequency": frequency,
                })

    index = {
        "index_format_version": "1.0.0",
        "corpus_version": built["corpus_version"],
        "analyser": {"name": "unicode-word-lowercase", "version": "1.0.0"},
        "documents": documents,
        "postings": {
            token: sorted(entries, key=lambda item: (item["document_id"], item["field"]))
            for token, entries in sorted(postings.items())
        },
    }
    corpus_bytes = canonical_bytes(built)
    index_bytes = canonical_bytes(index)
    release_id = sha256(corpus_bytes)
    corpus_asset = f"releases/{release_id}/corpus.json"
    index_asset = f"releases/{release_id}/search-index.json"
    manifest = {
        "manifest_version": "1.1.0",
        "builder_version": BUILD_VERSION,
        "asset_contract_version": "1.0.0",
        "assets": {
            "corpus": {
                "path": corpus_asset,
                "media_type": "application/json",
                "sha256": sha256(corpus_bytes),
                "size_bytes": len(corpus_bytes),
                "corpus_version": built["corpus_version"],
            },
            "search_index": {
                "path": index_asset,
                "media_type": "application/json",
                "sha256": sha256(index_bytes),
                "size_bytes": len(index_bytes),
                "index_format_version": index["index_format_version"],
                "analyser": index["analyser"],
                "corpus_version": built["corpus_version"],
            },
        },
        "release_id": release_id,
        "source_revision": source_revision,
        "corpus_version": built["corpus_version"],
        "input_schema_sha256": sha256(canonical_bytes(schema)),
        "input_seed_sha256": sha256(canonical_bytes(corpus)),
        "corpus_sha256": sha256(corpus_bytes),
        "search_index_sha256": sha256(index_bytes),
        "source_count": len(built["sources"]),
        "provision_count": len(built["provisions"]),
        "legal_event_count": len(built["legal_events"]),
        "legal_review_status": built["legal_review_status"],
        "currentness_certified": built["currentness_certified"],
        "deterministic": True,
    }
    return {
        "corpus.json": corpus_bytes,
        "search-index.json": index_bytes,
        corpus_asset: corpus_bytes,
        index_asset: index_bytes,
        "manifest.json": canonical_bytes(manifest),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--schema", type=Path, default=Path(__file__).parent / "schema" / "corpus.schema.json")
    parser.add_argument("--seed", type=Path, default=Path(__file__).parent / "seed" / "dva-full-act-comparison.json")
    parser.add_argument("--output", type=Path, default=Path(__file__).parent / "build")
    parser.add_argument("--source-revision", default="working-tree")
    args = parser.parse_args()
    try:
        schema = json.loads(args.schema.read_text(encoding="utf-8"))
        seed = json.loads(args.seed.read_text(encoding="utf-8"))
        artifacts = build_artifacts(seed, schema, args.source_revision)
        args.output.mkdir(parents=True, exist_ok=True)
        for name, content in artifacts.items():
            target = args.output / name
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(content)
    except (OSError, json.JSONDecodeError, ValueError) as exc:
        print(f"Corpus build failed: {exc}", file=sys.stderr)
        return 2
    print(f"Built {len(artifacts)} deterministic artifacts in {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
