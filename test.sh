#!/usr/bin/env bash
set -euo pipefail

gcc -Wall -Wextra -o /tmp/refund refund.c -lm
result=$(/tmp/refund 200 10)
echo "Refund result: $result"
test "$result" = "20.00"
