"""Check the large catalog channels and narrowly pinned literal percentages."""
import hashlib
import importlib.util
import json
from pathlib import Path
import unittest
from unittest.mock import patch

REPO = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("catalog_core", REPO / "bin/translation_core.py")
core = importlib.util.module_from_spec(spec)
spec.loader.exec_module(core)


CHANCE_IDS = {
    '-755762613469380418', '6179763588289635521', '8030987137292754353',
    '8490627638516091319', '8923185580538043485',
}


class CurrentChannelTests(unittest.TestCase):
    def test_full_catalog_matches_public_descriptor_and_coverage(self):
        for channel, version_prefix in (("current", "0.2."), ("v0.3", "0.3.")):
            with self.subTest(channel=channel):
                self.check_channel(channel, version_prefix)

    def check_channel(self, channel, version_prefix):
        base = REPO / "translations" / channel
        descriptor = json.loads((base / "latest.json").read_bytes())
        progress = json.loads((base / "progress.json").read_bytes())
        self.assertEqual(descriptor["catalog_path"], f"translations/{channel}/catalog.json")
        self.assertTrue(descriptor["version"].startswith(version_prefix))
        data = (REPO / descriptor["catalog_path"]).read_bytes()
        self.assertEqual(len(data), descriptor["catalog_bytes"])
        self.assertLessEqual(len(data), 64 * 1024**2)
        self.assertEqual(hashlib.sha256(data).hexdigest(), descriptor["catalog_sha256"])
        catalog = json.loads(data)
        rows = catalog["records"]
        self.assertEqual(progress["release"], descriptor["version"])
        self.assertEqual(progress["release"], catalog["translation_release"])
        self.assertEqual(catalog["source_build"], progress["source_build"])
        self.assertEqual(len(rows), len({r["id"] for r in rows}))
        self.assertEqual(len(rows), progress["translated"])
        self.assertEqual(len(rows) + progress["unchanged"], progress["source_total"])
        by_id = {row["id"]: row for row in rows}
        if channel == "current":
            self.assertTrue(CHANCE_IDS.isdisjoint(by_id))
        else:
            for identifier in CHANCE_IDS:
                row = by_id[identifier]
                source_hash, translation_hash, literal = core.REVIEWED_PERCENTAGE_PINS[identifier]
                self.assertEqual(source_hash, row["source_sha256"])
                self.assertEqual(translation_hash, hashlib.sha256(row["tr"].encode()).hexdigest())
                self.assertEqual(row["protected_tokens"].count(literal), 1)
        allowed = {"id", "tr", "source_sha256", "refs", "protected_tokens"}
        for row in rows:
            self.assertEqual(set(row), allowed)
            self.assertTrue(all(set(ref) == {"table", "row", "field"} for ref in row["refs"]))
            self.assertNotEqual(hashlib.sha256(row["tr"].encode()).hexdigest(), row["source_sha256"])

    def test_literal_chance_accepts_only_the_exact_pair_and_preserves_real_tokens(self):
        source = "50% chance {0}"
        translation = "%50 olasılık {0}"
        digest = lambda text: hashlib.sha256(text.encode()).hexdigest()
        pin = (digest(source), digest(translation), "% c")
        with patch.dict(core.REVIEWED_PERCENTAGE_PINS, {"1": pin}):
            def matches(identifier, english, turkish):
                return core.reviewed_percentage_tokens_match(
                    identifier, english, turkish, core.TOKEN_RE.findall(english),
                    core.TOKEN_RE.findall(turkish),
                )
            self.assertTrue(matches("1", source, translation))
            self.assertFalse(matches("2", source, translation))
            self.assertFalse(matches("1", source + "!", translation))
            self.assertFalse(matches("1", source, translation + "!"))
            self.assertFalse(core.reviewed_percentage_tokens_match(
                "1", source, translation, ["% c", "{0}"], [],
            ))

    def test_percentage_exception_rejects_other_text_or_id(self):
        for identifier, (_, _, literal) in core.REVIEWED_PERCENTAGE_PINS.items():
            self.assertFalse(core.reviewed_percentage_tokens_match(identifier, "changed", "değişti", [literal], []))
            self.assertFalse(core.reviewed_percentage_tokens_match("1", "changed", "değişti", [literal], []))
            self.assertFalse(core.reviewed_percentage_tokens_match(identifier, "changed", "değişti", ["%s"], []))


if __name__ == "__main__":
    unittest.main()
