#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
IMAGE_TAG="${1:-calculator-batch:ci}"
INPUT_CSV="smoke/smoke_input.csv"
EXPECTED_CSV="smoke/expected_output.csv"
ACTUAL_CSV="smoke-out/actual.csv"
CONTAINER_INPUT="/smoke/smoke_input.csv"
CONTAINER_OUTPUT="/out/actual.csv"

cleanup() {
  rm -f "$ACTUAL_CSV"
}
trap cleanup EXIT

mkdir -p smoke-out
docker run --rm \
  -v "$PWD/smoke:/smoke:ro" \
  -v "$PWD/smoke-out:/out" \
  "$IMAGE_TAG" "$CONTAINER_INPUT" "$CONTAINER_OUTPUT"

diff -u --strip-trailing-cr "$EXPECTED_CSV" "$ACTUAL_CSV"
