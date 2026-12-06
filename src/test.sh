#!/bin/bash
#src/test.sh
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
EXPECTED="Hello, Test!"
OUTPUT=$(node -e "console.log(require('${SCRIPT_DIR}/app')('Test'))")

if [ "$OUTPUT" == "$EXPECTED" ]; then
    echo "Test passed!"
    exit 0
else
    echo "Test failed! Expected '$EXPECTED' but got '$OUTPUT'"
    exit 1
fi

