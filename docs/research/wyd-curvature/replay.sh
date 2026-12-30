#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    printf '%s\n' 'Usage: sh replay.sh TOPIC_MATHLIB_ENV' >&2
    exit 2
fi

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
topic_dir=$(CDPATH= cd -- "$source_dir/../../.." && pwd -P)
lean_env=$(CDPATH= cd -- "$1" && pwd -P)
target="$topic_dir/lean/targets/proposition/Target.lean"
expected=6b603c9dbd6b298820d04b41941967162acd44ddeb038ea17fdb7afd3a8241e3
actual=$(LC_ALL=C shasum -a 256 "$target" | awk '{print $1}')
test "$actual" = "$expected"
for lock in lakefile.toml lake-manifest.json lean-toolchain; do
    cmp "$topic_dir/lean/environment/$lock" "$lean_env/$lock"
done

work_dir=$(mktemp -d "${TMPDIR:-/tmp}/wyd-curvature.XXXXXXXX")
trap 'for f in "$work_dir"/*; do if [ -f "$f" ]; then unlink "$f"; fi; done; rmdir "$work_dir"' EXIT
cp "$target" "$source_dir"/WYDCenter.lean "$source_dir"/WYDComparison.lean \
    "$source_dir"/WYDQubit.lean "$source_dir"/WYDTargetAudit.lean \
    "$source_dir"/WYDKernelBarrier.lean "$source_dir"/WYDBoundaryModel.lean \
    "$source_dir"/WYDSector.lean "$source_dir"/WYDSingleSmall.lean \
    "$source_dir"/WYDQubitPartialModel.lean "$source_dir"/WYDQubitPartials.lean \
    "$source_dir"/WYDSingleSmallUniform.lean "$source_dir"/WYDTwoValues.lean \
    "$source_dir"/WYDTwoValueNeighborhood.lean "$source_dir"/WYDLogarithmicTwoValue.lean "$work_dir/"
cd "$lean_env"
lake env sh -ec '
    export LEAN_PATH="$1${LEAN_PATH:+:$LEAN_PATH}"
    lean --version
    for module in Target WYDTargetAudit WYDCenter WYDQubit WYDComparison \
        WYDKernelBarrier WYDBoundaryModel WYDSector WYDSingleSmall \
        WYDQubitPartialModel WYDQubitPartials WYDSingleSmallUniform WYDTwoValues \
        WYDTwoValueNeighborhood WYDLogarithmicTwoValue; do
        lean --root="$1" --trust=0 -DwarningAsError=true \
            -o "$1/$module.olean" "$1/$module.lean"
        leanchecker -v "$module"
    done
' sh "$work_dir"
