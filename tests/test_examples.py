#!/usr/bin/env python3
"""Sanity checks for example .nc files (structure only, not a CNC simulator)."""

from __future__ import annotations

import os
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EXAMPLES = ROOT / "examples"


class TestExampleFiles(unittest.TestCase):
    def test_examples_exist(self):
        files = sorted(EXAMPLES.glob("*.nc"))
        self.assertGreaterEqual(len(files), 4)

    def test_each_file_has_markers(self):
        for path in sorted(EXAMPLES.glob("*.nc")):
            text = path.read_text(encoding="utf-8")
            with self.subTest(file=path.name):
                self.assertTrue(text.strip().startswith("%"), f"{path.name}: missing leading %")
                self.assertTrue(text.strip().endswith("%"), f"{path.name}: missing trailing %")
                self.assertIn("O9", text, f"{path.name}: missing program number")
                self.assertIn("M30", text, f"{path.name}: missing M30")
                self.assertIn("Educational template", text)
                self.assertIn("教学模板", text)

    def test_counted_loop_has_while(self):
        text = (EXAMPLES / "01_counted_loop.nc").read_text(encoding="utf-8")
        self.assertIn("WHILE", text)
        self.assertIn("END1", text)

    def test_safe_start_cancels_modes(self):
        text = (EXAMPLES / "03_safe_start_template.nc").read_text(encoding="utf-8")
        for code in ("G40", "G49", "G80", "G90"):
            self.assertIn(code, text)


if __name__ == "__main__":
    unittest.main()
