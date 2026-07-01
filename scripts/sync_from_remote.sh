#!/usr/bin/env bash

set -euo pipefail

REMOTE_RESULTS="remote:/REMOTE/RESULTS/FOLDER/"
LOCAL_RESULTS="./results/"

echo "Syncing results from ${REMOTE_RESULTS} to ${LOCAL_RESULTS}..."

mkdir -p "${LOCAL_RESULTS}"
rsync -av "${REMOTE_RESULTS}" "${LOCAL_RESULTS}"

echo "Results sync complete."
