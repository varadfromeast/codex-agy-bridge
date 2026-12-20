import json
import re
import tomllib
from pathlib import Path

ROOT = Path(__file__).parents[1]
PLUGIN = ROOT / "plugins" / "codex-agy-bridge"


def _read_json(path):
    return json.loads(path.read_text())


def test_desktop_plugin_tracks_package_and_marketplace():
    version = tomllib.loads((ROOT / "pyproject.toml").read_text())["project"]["version"]
    portable = _read_json(PLUGIN / "plugin.json")
    legacy = _read_json(PLUGIN / ".codex-plugin" / "plugin.json")
    entry = _read_json(ROOT / ".agents" / "plugins" / "marketplace.json")["plugins"][0]
    assert portable["version"] == legacy["version"] == version
    assert portable["name"] == legacy["name"] == entry["name"]
    assert (ROOT / entry["source"]["path"]).resolve() == PLUGIN
    assert re.search(
        rf"^bridge_version={re.escape(version)}$",
        (PLUGIN / "launch.sh").read_text(),
        re.M,
    )
    assert portable["extensions"]["com.openai"]["interface"] == legacy["interface"]


def test_desktop_mcp_manifests_launch_the_same_stdio_server():
    portable = _read_json(PLUGIN / "mcp.json")["mcpServers"]
    legacy = _read_json(PLUGIN / ".mcp.json")["mcpServers"]
    assert portable.keys() == legacy.keys()
    for name, entry in portable.items():
        assert entry.pop("type") == "stdio"
        assert entry == legacy[name]
        assert entry["command"] == "/bin/sh"
        assert (PLUGIN / "launch.sh").is_file()
        assert entry["args"] == ["${PLUGIN_ROOT}/launch.sh"]
