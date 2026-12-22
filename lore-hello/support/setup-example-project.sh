#!/usr/bin/env bash
# SPDX-License-Identifier: 0BSD

set -e

# temporary path
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT
cd "$TMP_DIR"

# create repository
lore repository create \
    lore://127.0.0.1:41337/my-project \
    --identity "noreply@releng.com"

# example file
echo "testing" >test.txt
sha256sum test.txt
lore stage test.txt

# create a commit
lore commit "initial commit"
lore push

# create a tag
lore branch create release-1.0.0
lore push release-1.0.0

echo "ready!"
