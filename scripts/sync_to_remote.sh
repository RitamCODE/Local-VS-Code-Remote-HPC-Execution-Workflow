#!/usr/bin/env bash

set -euo pipefail

LOCAL_CODE_FOLDER="./LOCAL_CODE_FOLDER/"
REMOTE_TARGET="remote:/REMOTE/CODE/FOLDER/"

echo "Syncing code from ${LOCAL_CODE_FOLDER} to ${REMOTE_TARGET}..."

rsync -av --delete \
  --exclude='.git' \
  --exclude='.vscode' \
  --exclude='__pycache__' \
  --exclude='.DS_Store' \
  --exclude='results' \
  --exclude='outputs' \
  --exclude='data' \
  "${LOCAL_CODE_FOLDER}" \
  "${REMOTE_TARGET}"

echo "Code sync complete."
