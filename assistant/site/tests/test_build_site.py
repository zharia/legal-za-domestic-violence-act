import hashlib
import json
import tempfile
import unittest
from pathlib import Path
from urllib.parse import urljoin

from build_site import build_site


class StaticSiteBuildTests(unittest.TestCase):
    def test_build_contains_app_client_and_canonical_assets(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / "site"
            manifest = build_site(output, "test-revision")
            self.assertEqual(manifest["source_revision"], "test-revision")
            for relative in (
                ".nojekyll", "index.html", "app.mjs", "styles.css", "search-client.mjs",
                "slm/browser-slm.mjs", "legal-extracts.mjs", "legal-guidance.mjs", "search-terms.mjs", "data/corpus.json", "data/search-index.json", "data/manifest.json",
            ):
                self.assertTrue((output / relative).is_file(), relative)
                self.assertGreater((output / relative).stat().st_size, 0, relative)
            corpus = json.loads((output / "data/corpus.json").read_text())
            for asset in manifest["assets"].values():
                path = output / "data" / asset["path"]
                self.assertTrue(path.is_file(), asset["path"])
                self.assertEqual(path.stat().st_size, asset["size_bytes"])
            self.assertEqual(manifest["provision_count"], len(corpus["provisions"]))
            self.assertEqual(manifest["provision_count"], 54)
            headings = {item["heading"] for item in corpus["provisions"]}
            self.assertIn("1. Definitions", headings)
            self.assertIn("22. Short title and commencement", headings)
            self.assertIn("Schedule", headings)
            self.assertTrue(any(item["logical_id"] == "DVA-116-1998-s2A" for item in corpus["provisions"]))

    def test_search_term_normaliser_is_packaged_for_both_site_consumers(self):
        root = Path(__file__).resolve().parents[1]
        client = (root.parent / "browser" / "search-client.mjs").read_text()
        extracts = (root / "legal-extracts.mjs").read_text()
        self.assertIn('from "./search-terms.mjs"', client)
        self.assertIn('from "./search-terms.mjs"', extracts)

    def test_optional_minisearch_asset_is_content_addressed_and_experimental(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            mini_path = root / "minisearch.json"
            asset = {
                "asset_schema_version": "1.0.0",
                "engine": "MiniSearch",
                "engine_version": "7.2.0",
                "status": "experimental_non_production",
                "corpus_version": "0.2.0",
                "provision_count": 54,
                "configuration": {"fields": ["heading", "path", "text"], "prefix": True, "fuzzy": 0.2},
                "index": {"documentCount": 54},
            }
            mini_bytes = json.dumps(asset, separators=(",", ":")).encode("utf-8")
            mini_path.write_bytes(mini_bytes)
            output = root / "site"
            manifest = build_site(output, "test-revision", mini_path)
            descriptor = manifest["assets"]["experimental_minisearch"]
            payload_path = output / "data" / descriptor["path"]
            self.assertTrue(payload_path.is_file())
            self.assertEqual(payload_path.read_bytes(), mini_bytes)
            self.assertEqual(descriptor["sha256"], hashlib.sha256(mini_bytes).hexdigest())
            self.assertEqual(descriptor["size_bytes"], len(mini_bytes))
            self.assertEqual(descriptor["status"], "experimental_non_production")
            self.assertEqual(descriptor["engine_version"], "7.2.0")
            config_bytes = json.dumps(asset["configuration"], ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode("utf-8")
            self.assertEqual(descriptor["configuration_sha256"], hashlib.sha256(config_bytes).hexdigest())

    def test_minisearch_asset_with_wrong_corpus_is_rejected(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            mini_path = root / "minisearch.json"
            mini_path.write_text(json.dumps({
                "asset_schema_version": "1.0.0",
                "engine": "MiniSearch",
                "engine_version": "7.2.0",
                "status": "experimental_non_production",
                "corpus_version": "wrong",
                "provision_count": 54,
                "configuration": {},
            }))
            with self.assertRaisesRegex(RuntimeError, "incompatible"):
                build_site(root / "site", "test-revision", mini_path)

    def test_asset_references_are_relative_for_pages_project_prefix(self):
        root = Path(__file__).resolve().parents[1]
        html = (root / "index.html").read_text()
        app = (root / "app.mjs").read_text()
        self.assertIn('./styles.css', html)
        self.assertIn('./app.mjs', html)
        self.assertIn('new URL("./data/", import.meta.url)', app)
        self.assertNotIn('href="/', html)
        self.assertNotIn('src="/', html)
        deployed_module = "https://zharia.github.io/legal-za-domestic-violence-act/app.mjs"
        self.assertEqual(
            urljoin(deployed_module, "./data/"),
            "https://zharia.github.io/legal-za-domestic-violence-act/data/",
        )

    def test_editorial_layout_exposes_navigation_search_and_provision_reader(self):
        root = Path(__file__).resolve().parents[1]
        html = (root / "index.html").read_text()
        app = (root / "app.mjs").read_text()
        css = (root / "styles.css").read_text()
        for required in (
            'id="contents-list"', 'id="search-form"', 'id="results"',
            'id="detail"', 'id="warnings"', 'id="ask-slm"', 'id="slm-answer"', 'Domestic Violence Act',
            "not an authoritative consolidation",
        ):
            self.assertIn(required, html)
        for required in ("renderContents", "showProvision", "resolveProvision", "data-query", "createLocalSlm", "lastSearchResponse", "buildLegalGuidance", "renderLegalGuidance"):
            self.assertIn(required, app)
        for token in ("--forest:", "--brass:", ".contents", ".provision-text", "@media"):
            self.assertIn(token, css)

    def test_full_act_is_navigable_and_exact_text_is_resolved_from_corpus(self):
        root = Path(__file__).resolve().parents[1]
        app = (root / "app.mjs").read_text()
        self.assertIn("corpus.provisions", app)
        self.assertIn("client.resolveProvision(provisionId)", app)
        self.assertIn("provision.text", app)
        self.assertIn("resolved.sources", app)
        self.assertIn("resolved.legal_events", app)


if __name__ == "__main__":
    unittest.main()
