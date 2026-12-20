#!/bin/sh
# Produce the local-MCP submission package with its CPython 3.12 macOS wheels.
set -eu
repo=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
cd "$repo"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT HUP INT TERM
plugin="$stage/codex-agy-bridge"
cp -R plugins/codex-agy-bridge "$plugin"
mkdir "$plugin/wheels"
# Use the same dependency versions and hashes as the project lockfile.
uv export --frozen --no-dev --no-emit-project --output-file "$plugin/requirements.txt" >/dev/null
uv build --wheel --out-dir "$plugin/wheels"
for platform in macosx_13_0_arm64 macosx_13_0_x86_64; do
    uv run --no-project --with pip --python 3.12 python -m pip download \
        --quiet --no-deps --only-binary=:all: --require-hashes \
        --python-version 3.12 --implementation cp --abi cp312 \
        --platform "$platform" --dest "$plugin/wheels" \
        --requirement "$plugin/requirements.txt"
done
mkdir -p dist
uv run --no-project --python 3.12 python - "$plugin" "$repo/dist" <<'PY'
import json
import pathlib
import sys
import zipfile

plugin = pathlib.Path(sys.argv[1])
dist = pathlib.Path(sys.argv[2])
version = json.loads((plugin / "plugin.json").read_text())["version"]
assert (plugin / "wheels" / f"codex_agy_bridge-{version}-py3-none-any.whl").is_file()
package = dist / f"codex-agy-bridge-desktop-{version}.zip"
with zipfile.ZipFile(package, "w", compression=zipfile.ZIP_DEFLATED) as archive:
    for file in sorted(plugin.rglob("*")):
        if file.is_file():
            archive.write(file, file.relative_to(plugin))
print(package)
PY
