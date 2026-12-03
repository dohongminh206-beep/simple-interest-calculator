#!/usr/bin/env bash
# Calculate simple interest from principal, annual rate and duration.
set -euo pipefail

read -r -p "Principal: " principal
read -r -p "Annual interest rate (%): " rate
read -r -p "Time (years): " years

for value in "$principal" "$rate" "$years"; do
  if [[ ! "$value" =~ ^([0-9]+([.][0-9]*)?|[.][0-9]+)$ ]]; then
    printf 'Error: enter nonnegative numbers only.\n' >&2
    exit 1
  fi
done

awk -v p="$principal" -v r="$rate" -v t="$years" 'BEGIN {
  interest = p * r * t / 100
  printf "Simple interest: %.2f\nTotal amount: %.2f\n", interest, p + interest
}'

