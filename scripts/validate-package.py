#!/usr/bin/env python3
"""Check the Chinese skill and its distribution formats with the standard library."""

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NAME = "humanizer-zh"
REPO = "holygeek00/humanizer-zh-cn"


def read(path):
    return (ROOT / path).read_text(encoding="utf-8")


def manifest(path):
    return json.loads(read(path))


def check(condition, message):
    if not condition:
        raise SystemExit(message)


def capture(pattern, text, field):
    match = re.search(pattern, text, re.MULTILINE)
    check(match, f"Missing or invalid {field}")
    return match.group(1)


skill = read("SKILL.md")
readme = read("README.md")
header = capture(r"\A---\n([\s\S]+?)\n---\n", skill, "frontmatter")
check(f"name: {NAME}" in header.splitlines(), "Incorrect skill name")
check("license: MIT" in header.splitlines(), "Missing MIT license")
check(not re.search(r"^(version|compatibility|allowed-tools):", header, re.M),
      "Unexpected top-level frontmatter key")
version = capture(r'^metadata:\n  version: "(\d+\.\d+\.\d+-zh\.\d+)"$', header, "metadata.version")
description = capture(r"^description: \|\n  (\S.*)$", header, "description")
check(capture(r"^- \*\*([0-9][^*]+)\*\*", readme, "README version") == version,
      "Update README release notes")
check(capture(r"^## ([0-9].*)$", read("CHANGELOG.md"), "changelog version") == version,
      "Update CHANGELOG.md")
check(len(skill.splitlines()) <= 500, "SKILL.md exceeds 500 lines")
patterns = re.findall(r"^### (\d+)\. (.+)$", skill, re.M)
table = re.findall(r"^\| (\d+) \| ([^|]+) \|", readme, re.M)
check([n for n, _ in patterns] == [str(n) for n in range(1, 34)], "Expected patterns 1-33 in order")
check(table == patterns, "README pattern numbers and titles must match SKILL.md in order")
check((ROOT / "SKILL.md").read_bytes() == (ROOT / "skills/humanizer-zh/SKILL.md").read_bytes(),
      "Copy SKILL.md to skills/humanizer-zh/SKILL.md")
check("Copyright (c) 2025 Siqi Chen" in read("LICENSE"), "Missing upstream copyright")
for path in ("README.md", "SKILL.md", "LOCALIZATION.md"):
    text = read(path)
    check("Siqi Chen" in text and "https://github.com/blader/humanizer" in text,
          f"Missing attribution in {path}")
check("$humanizer-zh" in read("agents/openai.yaml"), "Incorrect default prompt")

for path, source in ((".claude-plugin/marketplace.json", "./"),
                     (".agents/plugins/marketplace.json", {"source": "local", "path": "./skills"})):
    market = manifest(path)
    check(market["name"] == "humanizer-zh-cn" and len(market["plugins"]) == 1, path)
    entry = market["plugins"][0]
    check(entry["name"] == NAME and entry["source"] == source, f"Incorrect plugin source in {path}")
    if path.startswith(".claude"):
        check(entry["description"] == description, f"Update description in {path}")

for path, loader in ((".claude-plugin/plugin.json", ["./"]), (".cursor-plugin/plugin.json", None),
                     ("skills/.codex-plugin/plugin.json", "./humanizer-zh"), ("package.json", ["./"])):
    plugin = manifest(path)
    check(plugin["name"] == NAME and plugin["license"] == "MIT", f"Incorrect identity in {path}")
    check(plugin["description"] == description, f"Update description in {path}")
    if path == "package.json":
        check("version" not in plugin and plugin["repository"] == f"github:{REPO}", path)
        check(plugin["pi"]["skills"] == loader, "Check pi skill location")
    else:
        check(plugin["version"] == version, f"Update version in {path}")
        check(plugin["repository"] == f"https://github.com/{REPO}", f"Check repository in {path}")
        check(plugin.get("skills") == loader, f"Check skill location in {path}")

print(f"Chinese Humanizer package v{version} is valid")
