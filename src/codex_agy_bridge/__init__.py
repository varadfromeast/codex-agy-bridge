"""Codex to Antigravity CLI MCP bridge."""

from importlib.metadata import PackageNotFoundError, version

try:
    __version__ = version("codex-agy-bridge")
except PackageNotFoundError:
    __version__ = "unknown"
