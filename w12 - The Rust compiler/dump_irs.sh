#!/usr/bin/env bash
# Generate Rust compiler intermediate representations (AST, HIR, THIR, MIR, LLVM IR)
# for a Cargo crate and save each representation into a separate file.
#
# Usage:
#   ./dump_irs.sh [CRATE_DIR] [OUT_DIR] [-- CARGO_ARGS...]
#
# Examples:
#   ./dump_irs.sh code2test
#   ./dump_irs.sh code2test ./ir_dump
#   ./dump_irs.sh code2test ./ir_dump -- --release
#   TOOLCHAIN=nightly-2026-11-26 ./dump_irs.sh code2test

set -euo pipefail

usage() {
  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
}

CRATE_DIR=""
OUT_DIR=""
CARGO_ARGS=()

while (($# > 0)); do
  case "$1" in
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      CARGO_ARGS=("$@")
      break
      ;;
    *)
      if [[ -z "$CRATE_DIR" ]]; then
        CRATE_DIR="$1"
      elif [[ -z "$OUT_DIR" ]]; then
        OUT_DIR="$1"
      else
        echo "Unexpected argument: $1" >&2
        usage >&2
        exit 2
      fi
      shift
      ;;
  esac
done

CRATE_DIR="${CRATE_DIR:-.}"
OUT_DIR="${OUT_DIR:-$CRATE_DIR/ir}"

if [[ ! -f "$CRATE_DIR/Cargo.toml" ]]; then
  echo "Error: Cargo.toml not found in '$CRATE_DIR'" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
CRATE_ABS="$(cd "$CRATE_DIR" && pwd)"
OUT_ABS="$(cd "$OUT_DIR" && pwd)"

if [[ -z "${TOOLCHAIN+x}" ]]; then
  if (cd "$CRATE_ABS" && rustc --version 2>/dev/null | grep -q 'nightly'); then
    TOOLCHAIN=""
  elif command -v rustup >/dev/null 2>&1 && rustup run nightly rustc --version >/dev/null 2>&1; then
    TOOLCHAIN="+nightly"
  else
    TOOLCHAIN=""
  fi
elif [[ -n "$TOOLCHAIN" && "$TOOLCHAIN" != +* ]]; then
  TOOLCHAIN="+$TOOLCHAIN"
fi

run_cargo() {
  (
    cd "$CRATE_ABS"
    if [[ -n "$TOOLCHAIN" ]]; then
      cargo "$TOOLCHAIN" rustc ${CARGO_ARGS[@]+"${CARGO_ARGS[@]}"} "$@"
    else
      cargo rustc ${CARGO_ARGS[@]+"${CARGO_ARGS[@]}"} "$@"
    fi
  )
}

UNPRETTY_REPS=(
  "ast-tree"
  "hir"
  "hir-tree"
  "thir-flat"
  "thir-tree"
  "mir"
)

for rep in "${UNPRETTY_REPS[@]}"; do
  out_file="$OUT_ABS/${rep}.txt"
  echo "Generating ${rep} -> ${out_file}"
  run_cargo -- -Z "unpretty=${rep}" > "$out_file"
done

llvm_file="$OUT_ABS/llvm-ir.ll"
echo "Generating llvm-ir -> ${llvm_file}"
run_cargo -- --emit="llvm-ir=${llvm_file}"

echo "Done. Generated representations in: ${OUT_ABS}"
