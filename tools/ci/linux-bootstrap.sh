#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."

ci=build/ci-linux
mkdir -p "$ci"
compiler/pure/lslc-qbe compiler/pure/lslc_qbe.lsl "$ci/stage1"
"$ci/stage1" compiler/pure/lslc_qbe.lsl "$ci/stage2"
"$ci/stage2" compiler/pure/lslc_qbe.lsl "$ci/stage3"
cmp "$ci/stage2" "$ci/stage3"

python3 tools/ci/target_tests.py build --compiler "$ci/stage3" --target linux-x86_64 --output "$ci/bundle"
python3 tools/ci/target_tests.py run "$ci/bundle"
"$ci/stage3" --unsafe compiler/pure/cli.lsl "$ci/lsl"
python3 tests/compiler/test_registry_signature.py "$ci/lsl"
