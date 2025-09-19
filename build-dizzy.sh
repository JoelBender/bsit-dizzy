#!/bin/bash

# download the latest TTL files
for f in Brick+extensions.ttl Brick+imports.ttl Brick-only.ttl Brick.ttl; do
    wget --quiet https://github.com/BrickSchema/Brick/releases/download/nightly/$f -O $f
done

# build the module
uv run build-dizzy.py

# format it
uv run ruff format dizzy.py
