#!/usr/bin/env python3
"""Build the static GitHub Pages application and its canonical data assets."""
from __future__ import annotations

import argparse
import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SITE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "assistant/corpus"))
from build_corpus import build_artifacts  # noqa: E402


def build_site(output: Path, source_revision: str) -> dict[str, object]:
    schema_path = ROOT / "assistant/corpus/schema/corpus.schema.json"
    seed_path = ROOT / "assistant/corpus/seed/dva-full-act-comparison.json"
    schema = json.loads(schema_path.read_text(encoding="utf-8"))
    seed = json.loads(seed_path.read_text(encoding="utf-8"))
    artifacts = build_artifacts(seed, schema, source_revision)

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

    for name in ("index.html", "app.mjs", "styles.css"):
        shutil.copy2(SITE / name, output / name)
    shutil.copy2(ROOT / "assistant/browser/search-client.mjs", output / "search-client.mjs")
    (output / "slm").mkdir(parents=True, exist_ok=True)
    shutil.copy2(ROOT / "assistant/slm/browser-slm.mjs", output / "slm/browser-slm.mjs")
    (output / ".nojekyll").write_text("\n", encoding="utf-8")

    required = [
        output / ".nojekyll",
        output / "index.html",
        output / "app.mjs",
        output / "styles.css",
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
    args = parser.parse_args()
    manifest = build_site(args.output.resolve(), args.source_revision)
    print(
        f"Built Pages site: corpus={manifest['corpus_version']} "
        f"provisions={manifest['provision_count']} "
        f"manifest={manifest['corpus_sha256']} "
        f"source={manifest['source_revision']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
