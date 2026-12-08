#!/bin/bash
# Apply one version's patches to a synced LineageOS 24.0 tree.
# usage: ./apply-patches.sh <version folder> <lineage tree>
set -eu
P=$(cd "$1" && pwd)/patches
TREE=$(cd "$2" && pwd)
find "$P" -name '*.patch' -printf '%h\n' | sort -u | while read -r dir; do
    path=${dir#"$P"/}
    git -C "$TREE/$path" -c user.name=lt02-setup -c user.email=setup@localhost am -q "$dir"/*.patch
    echo "ok $path"
done
