#!/usr/bin/env python3
"""Validate the South African Domestic Violence benchmark corpus and answer rubric.

Uses only the Python standard library. Run from any working directory:
  python3 assistant/benchmarks/validate_benchmark.py
"""
from __future__ import annotations

import json
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BENCHMARK_DIR = ROOT / "assistant" / "benchmarks"
DATASET_PATH = BENCHMARK_DIR / "domestic-violence-questions-v1.json"
DATASET_SCHEMA_PATH = BENCHMARK_DIR / "schema" / "domestic-violence-questions.schema.json"
RUBRIC_PATH = BENCHMARK_DIR / "domestic-violence-answer-rubric-v0.1.json"
RUBRIC_SCHEMA_PATH = BENCHMARK_DIR / "schema" / "domestic-violence-answer-rubric.schema.json"


class ValidationError(Exception):
    pass


def load_json(path: Path):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except FileNotFoundError as exc:
        raise ValidationError(f"missing file: {path.relative_to(ROOT)}") from exc
    except json.JSONDecodeError as exc:
        raise ValidationError(f"invalid JSON in {path.relative_to(ROOT)}: {exc}") from exc


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValidationError(message)


def main() -> int:
    dataset = load_json(DATASET_PATH)
    dataset_schema = load_json(DATASET_SCHEMA_PATH)
    rubric = load_json(RUBRIC_PATH)
    rubric_schema = load_json(RUBRIC_SCHEMA_PATH)

    questions = dataset.get("questions", [])
    categories = dataset.get("categories", [])
    expected_ids = [f"DVAQ-{number:03d}" for number in range(1, 401)]
    actual_ids = [item.get("id") for item in questions]

    require(dataset.get("count") == 400 and len(questions) == 400,
            "dataset must declare and contain exactly 400 questions")
    require(actual_ids == expected_ids,
            "question IDs must be unique, ordered and contiguous from DVAQ-001 to DVAQ-400")
    require(len({item.get("question", "").strip().casefold() for item in questions}) == 400,
            "canonical question text contains duplicates")
    category_ids = [item.get("id") for item in categories]
    require(len(category_ids) == 20 and len(set(category_ids)) == 20,
            "dataset must declare exactly 20 unique categories")
    counts = Counter(item.get("category") for item in questions)
    require(set(counts) == set(category_ids), "question category references do not match declared categories")
    for category in categories:
        require(category.get("question_count") == 20 and counts[category["id"]] == 20,
                f"category {category.get('id')} must contain exactly 20 questions")

    require(dataset_schema.get("properties", {}).get("count", {}).get("const") == 400,
            "question schema count constant must be 400")
    require(dataset_schema.get("properties", {}).get("questions", {}).get("minItems") == 400,
            "question schema minItems must be 400")
    require(dataset_schema.get("properties", {}).get("questions", {}).get("maxItems") == 400,
            "question schema maxItems must be 400")

    cases = rubric.get("cases", [])
    profiles = rubric.get("profiles", [])
    case_ids = [case.get("question_id") for case in cases]
    profile_ids = [profile.get("id") for profile in profiles]
    require(rubric.get("status") == "engineering_draft_legal_review_required",
            "rubric status must retain the legal-review gate")
    require(rubric.get("case_count") == 400 and len(cases) == 400,
            "rubric must contain exactly 400 case mappings")
    require(case_ids == expected_ids, "rubric must map every question exactly once in canonical order")
    require(len(profiles) == 20 and len(set(profile_ids)) == 20,
            "rubric must contain exactly 20 unique category profiles")
    require(set(profile_ids) == set(category_ids),
            "rubric profile IDs must match the question categories")
    require(all(case.get("profile_id") in set(profile_ids) for case in cases),
            "rubric case references an unknown profile")
    require(all(case.get("question_specific_review") == "required" for case in cases),
            "all cases must remain flagged for question-specific review")
    require(all(profile.get("legal_review_status") ==
                "not_reviewed_by_south_african_legal_practitioner" for profile in profiles),
            "all profiles must retain explicit independent legal-review status")
    weights = [item.get("weight", 0) for item in rubric.get("scoring_dimensions", [])]
    require(sum(weights) == 100, "rubric scoring weights must total 100")
    require(rubric_schema.get("properties", {}).get("case_count", {}).get("const") == 400,
            "rubric schema case_count constant must be 400")
    require(rubric_schema.get("properties", {}).get("cases", {}).get("minItems") == 400,
            "rubric schema cases minItems must be 400")
    require(rubric_schema.get("properties", {}).get("cases", {}).get("maxItems") == 400,
            "rubric schema cases maxItems must be 400")

    print("PASS: 400 canonical questions; 20 categories × 20; unique IDs and question text.")
    print("PASS: 400 rubric mappings; 20 matching profiles; no missing or duplicate case mappings.")
    print("PASS: scoring weights total 100; legal-review gates remain explicit.")
    print("PASS: both JSON Schemas are valid JSON and their fixed-count constraints agree.")
    print("NOTE: this structural validator does not validate legal correctness or fully implement JSON Schema.")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ValidationError as error:
        print(f"FAIL: {error}", file=sys.stderr)
        raise SystemExit(1)
