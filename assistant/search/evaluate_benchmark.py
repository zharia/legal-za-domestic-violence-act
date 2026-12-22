#!/usr/bin/env python3
"""Evaluate deterministic search against the checked-in, labelled regression set."""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "corpus"))
from build_corpus import build_artifacts
from search_engine import search


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seed", type=Path, default=HERE.parent / "corpus" / "seed" / "dva-inserted-provisions.json")
    parser.add_argument("--schema", type=Path, default=HERE.parent / "corpus" / "schema" / "corpus.schema.json")
    parser.add_argument("--benchmark", type=Path, default=HERE / "benchmark.json")
    parser.add_argument("--minimum-recall-at-1", type=float, default=1.0)
    args = parser.parse_args()
    try:
        corpus = json.loads(args.seed.read_text(encoding="utf-8"))
        schema = json.loads(args.schema.read_text(encoding="utf-8"))
        benchmark = json.loads(args.benchmark.read_text(encoding="utf-8"))
        artifacts = build_artifacts(corpus, schema, "benchmark")
        built = json.loads(artifacts["corpus.json"])
        index = json.loads(artifacts["search-index.json"])
        hits = 0
        reciprocal_rank = 0.0
        by_class: dict[str, list[bool]] = {}
        for case in benchmark["cases"]:
            response = search(built, index, {
                "contract_version": "1.0.0",
                "request_id": case["id"],
                "query": case["query"],
                "limit": 10,
            })
            ids = [item["provision_id"] for item in response["results"]]
            rank = ids.index(case["expected_top"]) + 1 if case["expected_top"] in ids else None
            passed = rank == 1
            hits += int(passed)
            reciprocal_rank += 1.0 / rank if rank else 0.0
            by_class.setdefault(case["class"], []).append(passed)
        total = len(benchmark["cases"])
        recall_at_1 = hits / total if total else 0.0
        mrr = reciprocal_rank / total if total else 0.0
        print(json.dumps({
            "benchmark_version": benchmark["benchmark_version"],
            "case_count": total,
            "recall_at_1": round(recall_at_1, 4),
            "mrr": round(mrr, 4),
            "by_class_recall_at_1": {
                key: round(sum(values) / len(values), 4)
                for key, values in sorted(by_class.items())
            },
        }, indent=2, sort_keys=True))
        return 0 if recall_at_1 >= args.minimum_recall_at_1 else 1
    except (OSError, json.JSONDecodeError, ValueError, KeyError) as exc:
        print(f"Benchmark failed: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
