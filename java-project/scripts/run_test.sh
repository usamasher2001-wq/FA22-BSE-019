#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="build/classes"
REPORT_DIR="reports"
REPORT_FILE="${REPORT_DIR}/junit-results.xml"

mkdir -p "${REPORT_DIR}"

# Run the test class. Capture exit code.
java -cp "${OUT_DIR}" com.example.AppTest
TEST_EXIT=$?

# Create a minimal JUnit XML for Jenkins to read.
# If test passed, failures = 0. If failed, failures = 1 and we include a failure message.
if [ "${TEST_EXIT}" -eq 0 ]; then
  cat > "${REPORT_FILE}" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<testsuite name="AppTestSuite" tests="1" failures="0" errors="0" skipped="0">
  <testcase classname="com.example.AppTest" name="testAdd"/>
</testsuite>
EOF
  echo "Test passed. Report written to ${REPORT_FILE}"
  exit 0
else
  # Get last line from test output for message, if any
  FAILURE_MSG="AppTest failed"
  cat > "${REPORT_FILE}" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<testsuite name="AppTestSuite" tests="1" failures="1" errors="0" skipped="0">
  <testcase classname="com.example.AppTest" name="testAdd">
    <failure message="${FAILURE_MSG}">${FAILURE_MSG}</failure>
  </testcase>
</testsuite>
EOF
  echo "Test failed. Report written to ${REPORT_FILE}"
  exit 1
fi