#!/bin/sh
# Desktop applications may start with a minimal PATH.
set -eu
export PATH="$PATH:$HOME/.local/bin:$HOME/.cargo/bin:$HOME/.gemini/antigravity-cli/bin:/opt/homebrew/bin:/usr/local/bin"
plugin_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
bridge_version=0.1.13
if ! command -v uvx >/dev/null 2>&1; then
    printf '%s\n' 'AGY Bridge requires uv (https://docs.astral.sh/uv/getting-started/installation/).' >&2
    exit 127
fi
# The submission ZIP includes its own wheels. Git marketplace installs use PyPI.
if [ -d "$plugin_dir/wheels" ]; then
    exec uvx --offline --no-index --find-links "$plugin_dir/wheels" --python 3.12 --from "codex-agy-bridge==$bridge_version" codex-agy-bridge
fi
exec uvx --from "codex-agy-bridge==$bridge_version" codex-agy-bridge
