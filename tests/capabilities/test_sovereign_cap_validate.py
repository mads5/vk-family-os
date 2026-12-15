#!/usr/bin/env python3
"""Host-side negative tests for sovereign-cap manifest validation (no guest required)."""

from __future__ import annotations

import importlib.util
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MOD_PATH = ROOT / "modules" / "capabilities" / "sovereign-cap.py"


def load_mod():
    spec = importlib.util.spec_from_file_location("sovereign_cap", MOD_PATH)
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


class ValidateTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.mod = load_mod()

    def test_seed_manifests_valid(self):
        seed = ROOT / "modules" / "capabilities" / "seed"
        for path in sorted(seed.glob("*.json")):
            data = self.mod.load_json(path)
            self.mod.validate_manifest(data)

    def test_rejects_shell_exec(self):
        bad = {
            "id": "evil",
            "name": "Evil",
            "provider": "test",
            "integrationLevel": 0,
            "launch": {
                "kind": "exec",
                "argv": ["/run/current-system/sw/bin/bash", "-c", "id"],
            },
            "availability": {
                "kind": "exec",
                "argv": ["/run/current-system/sw/bin/bash", "-c", "id"],
            },
            "dataOwner": "user",
            "lifecycle": "user",
        }
        with self.assertRaises(SystemExit):
            self.mod.validate_manifest(bad, for_register=True)

    def test_rejects_metacharacters(self):
        bad = {
            "id": "pipe",
            "name": "Pipe",
            "provider": "test",
            "integrationLevel": 0,
            "launch": {
                "kind": "exec",
                "argv": ["/run/current-system/sw/bin/firefox", "a|b"],
            },
            "availability": {
                "kind": "exec",
                "argv": ["/run/current-system/sw/bin/firefox"],
            },
            "dataOwner": "user",
            "lifecycle": "user",
        }
        with self.assertRaises(SystemExit):
            self.mod.validate_manifest(bad, for_register=True)

    def test_rejects_bad_desktop_id(self):
        bad = {
            "id": "baddesk",
            "name": "Bad",
            "provider": "test",
            "integrationLevel": 0,
            "launch": {"kind": "desktop", "desktopId": "../evil.desktop"},
            "availability": {"kind": "desktop", "desktopId": "../evil.desktop"},
            "dataOwner": "user",
            "lifecycle": "user",
        }
        with self.assertRaises(SystemExit):
            self.mod.validate_manifest(bad, for_register=True)

    def test_register_unregister_user(self):
        mod = self.mod
        with tempfile.TemporaryDirectory() as tmp:
            user_dir = Path(tmp) / "capabilities"
            mod.USER_DIR = user_dir
            mod.SYSTEM_DIR = Path(tmp) / "empty-system"
            mod.SYSTEM_DIR.mkdir()
            manifest = {
                "id": "demo-cap",
                "name": "Demo",
                "provider": "test",
                "integrationLevel": 0,
                "launch": {"kind": "desktop", "desktopId": "firefox.desktop"},
                "availability": {"kind": "desktop", "desktopId": "firefox.desktop"},
                "dataOwner": "user",
                "lifecycle": "user",
            }
            src = Path(tmp) / "demo.json"
            src.write_text(__import__("json").dumps(manifest), encoding="utf-8")

            class Args:
                file = str(src)

            mod.cmd_register(Args())
            self.assertTrue((user_dir / "demo-cap.json").is_file())
            caps = mod.load_all()
            self.assertIn("demo-cap", caps)

            class UArgs:
                id = "demo-cap"

            mod.cmd_unregister(UArgs())
            self.assertFalse((user_dir / "demo-cap.json").exists())


if __name__ == "__main__":
    unittest.main()
