#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="build/classes"
DIST_DIR="build/dist"
MAIN_CLASS="com.example.App"
JAR_NAME="app-demo.jar"

mkdir -p "${DIST_DIR}"
# create a manifest
MANIFEST="${DIST_DIR}/manifest.txt"
echo "Main-Class: ${MAIN_CLASS}" > "${MANIFEST}"

# create jar
jar cfm "${DIST_DIR}/${JAR_NAME}" "${MANIFEST}" -C "${OUT_DIR}" .
echo "Created jar at ${DIST_DIR}/${JAR_NAME}"