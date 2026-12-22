#!/usr/bin/env python3
"""Emit shared conformance responses for the Python search runtime."""
import json
import os
from pathlib import Path
from search_engine import search

directory = Path(os.environ["CORPUS_BUILD_DIR"])
fixture = json.loads(Path("assistant/search/parity-cases.json").read_text(encoding="utf-8"))
corpus = json.loads((directory / "corpus.json").read_text(encoding="utf-8"))
index = json.loads((directory / "search-index.json").read_text(encoding="utf-8"))
responses = [search(corpus, index, request) for request in fixture["requests"]]
print(json.dumps(responses, ensure_ascii=False, sort_keys=True, separators=(",", ":")))
