import json
import tempfile
import unittest
from pathlib import Path

from build_site import build_site


class StaticSiteBuildTests(unittest.TestCase):
    def test_build_contains_app_client_and_canonical_assets(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / "site"
            manifest = build_site(output, "test-revision")
            self.assertEqual(manifest["source_revision"], "test-revision")
            for relative in (
                ".nojekyll", "index.html", "app.mjs", "styles.css", "search-client.mjs",
                "data/corpus.json", "data/search-index.json", "data/manifest.json",
            ):
                self.assertTrue((output / relative).is_file(), relative)
                self.assertGreater((output / relative).stat().st_size, 0, relative)
            corpus = json.loads((output / "data/corpus.json").read_text())
            self.assertEqual(manifest["provision_count"], len(corpus["provisions"]))
            self.assertEqual(manifest["provision_count"], 38)
            headings = {item["heading"] for item in corpus["provisions"]}
            self.assertIn("1. Definitions", headings)
            self.assertIn("22. Short title and commencement", headings)
            self.assertIn("Schedule", headings)
            self.assertTrue(any(item["logical_id"] == "DVA-116-1998-s2A" for item in corpus["provisions"]))

    def test_asset_references_are_relative_for_pages_project_prefix(self):
        html = (Path(__file__).resolve().parents[1] / "index.html").read_text()
        app = (Path(__file__).resolve().parents[1] / "app.mjs").read_text()
        self.assertIn('./styles.css', html)
        self.assertIn('./app.mjs', html)
        self.assertIn('new URL("./data/", import.meta.url)', app)
        self.assertNotIn('href="/', html)
        self.assertNotIn('src="/', html)
        from urllib.parse import urljoin
        deployed_module = "https://zharia.github.io/legal-za-domestic-violence-act/app.mjs"
        self.assertEqual(urljoin(deployed_module, "./data/"), "https://zharia.github.io/legal-za-domestic-violence-act/data/")

    def test_full_act_scope_and_empty_search_are_explained_not_blocked(self):
        root = Path(__file__).resolve().parents[1]
        html = (root / "index.html").read_text()
        app = (root / "app.mjs").read_text()
        self.assertIn("complete-Act comparison corpus", html)
        self.assertIn("sections 1–22", html)
        self.assertIn("retrieval remains enabled", app)
        self.assertIn("complete-Act comparison corpus", app)
        self.assertIn("corpus.provisions.map", app)


if __name__ == "__main__":
    unittest.main()
