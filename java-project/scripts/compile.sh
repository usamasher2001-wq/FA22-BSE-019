#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="src"
OUT_DIR="build/classes"

mkdir -p "${OUT_DIR}"
# Compile all .java files into build/classes
javac -d "${OUT_DIR}" $(find ${SRC_DIR} -name "*.java")
echo "Compiled Java sources to ${OUT_DIR}"