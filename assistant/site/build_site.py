#!/usr/bin/env python3
"""Build the static GitHub Pages application and its canonical data assets."""
from __future__ import annotations

import argparse
import hashlib
import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SITE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "assistant/corpus"))
from build_corpus import build_artifacts  # noqa: E402


def build_site(output: Path, source_revision: str, minisearch_index: Path | None = None) -> dict[str, object]:
    schema_path = ROOT / "assistant/corpus/schema/corpus.schema.json"
    seed_path = ROOT / "assistant/corpus/seed/dva-full-act-comparison.json"
    schema = json.loads(schema_path.read_text(encoding="utf-8"))
    seed = json.loads(seed_path.read_text(encoding="utf-8"))
    artifacts = build_artifacts(seed, schema, source_revision)
    if minisearch_index is not None:
        mini_bytes = minisearch_index.read_bytes()
        mini = json.loads(mini_bytes)
        corpus = json.loads(artifacts["corpus.json"])
        if (mini.get("asset_schema_version") != "1.0.0" or
                mini.get("engine") != "MiniSearch" or
                mini.get("engine_version") != "7.2.0" or
                mini.get("status") != "experimental_non_production" or
                mini.get("corpus_version") != corpus["corpus_version"] or
                mini.get("provision_count") != len(corpus["provisions"])):
            raise RuntimeError("MiniSearch asset is incompatible with this corpus or experiment contract")
        mini_sha = hashlib.sha256(mini_bytes).hexdigest()
        config_bytes = json.dumps(mini["configuration"], ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode("utf-8")
        config_sha = hashlib.sha256(config_bytes).hexdigest()
        manifest = json.loads(artifacts["manifest.json"])
        mini_path = f"releases/{manifest['release_id']}/minisearch-{mini_sha}.json"
        manifest["assets"]["experimental_minisearch"] = {
            "path": mini_path,
            "media_type": "application/json",
            "sha256": mini_sha,
            "size_bytes": len(mini_bytes),
            "corpus_version": mini["corpus_version"],
            "engine": mini["engine"],
            "engine_version": mini["engine_version"],
            "status": mini["status"],
            "configuration_sha256": config_sha,
            "asset_schema_version": mini["asset_schema_version"],
        }
        artifacts[mini_path] = mini_bytes
        artifacts["manifest.json"] = (json.dumps(manifest, ensure_ascii=False, sort_keys=True, indent=2) + "\n").encode("utf-8")

    if output.exists():
        shutil.rmtree(output)
    (output / "data").mkdir(parents=True)
    for name, content in artifacts.items():
        target = output / "data" / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(content)

    built_corpus = json.loads(artifacts["corpus.json"].decode("utf-8"))
    if (built_corpus.get("corpus_status") != "experimental_seed" or
            built_corpus.get("legal_review_status") == "approved" or
            built_corpus.get("currentness_certified") is not False):
        raise RuntimeError("preview builder refuses a corpus outside the experimental, unapproved, uncertified state")

    for name in ("index.html", "app.mjs", "styles.css", "legal-extracts.mjs", "legal-guidance.mjs", "reviewer.html", "reviewer.mjs", "reviewer.css"):
        shutil.copy2(SITE / name, output / name)
    shutil.copy2(ROOT / "assistant/browser/search-client.mjs", output / "search-client.mjs")
    shutil.copy2(ROOT / "assistant/browser/search-terms.mjs", output / "search-terms.mjs")
    reviewer_data = output / "data" / "reviewer"
    reviewer_data.mkdir(parents=True, exist_ok=True)
    for name in ("domestic-violence-questions-v1.json", "domestic-violence-answer-rubric-v0.1.json", "domestic-violence-case-specifications-v0.1.json"):
        shutil.copy2(ROOT / "assistant" / "benchmarks" / name, reviewer_data / name)
    (output / "slm").mkdir(parents=True, exist_ok=True)
    shutil.copy2(ROOT / "assistant/slm/browser-slm.mjs", output / "slm/browser-slm.mjs")
    (output / ".nojekyll").write_text("\n", encoding="utf-8")

    required = [
        output / ".nojekyll",
        output / "index.html",
        output / "reviewer.html",
        output / "reviewer.mjs",
        output / "reviewer.css",
        output / "data/reviewer/domestic-violence-questions-v1.json",
        output / "data/reviewer/domestic-violence-answer-rubric-v0.1.json",
        output / "data/reviewer/domestic-violence-case-specifications-v0.1.json",
        output / "app.mjs",
        output / "styles.css",
        output / "legal-extracts.mjs",
        output / "legal-guidance.mjs",
        output / "search-client.mjs",
        output / "slm/browser-slm.mjs",
        output / "data/corpus.json",
        output / "data/search-index.json",
        output / "data/manifest.json",
    ]
    missing = [str(path.relative_to(output)) for path in required if not path.is_file() or path.stat().st_size == 0]
    if missing:
        raise RuntimeError("site artifact is incomplete: " + ", ".join(missing))
    return json.loads((output / "data/manifest.json").read_text(encoding="utf-8"))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--source-revision", required=True)
    parser.add_argument("--minisearch-index", type=Path)
    args = parser.parse_args()
    manifest = build_site(args.output.resolve(), args.source_revision, args.minisearch_index)
    print(
        f"Built Pages site: corpus={manifest['corpus_version']} "
        f"provisions={manifest['provision_count']} "
        f"manifest={manifest['corpus_sha256']} "
        f"source={manifest['source_revision']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
