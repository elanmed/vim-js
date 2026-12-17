#!/bin/bash

mode="$1"
if [[ $mode != "write" && $mode != "check" ]]; then
  echo "Usage: $0 <write|check>" >&2
  exit 1
fi

npx prettier "--$mode" src/ tests/ manifest/ playwright.config.js package.json || exit 1
