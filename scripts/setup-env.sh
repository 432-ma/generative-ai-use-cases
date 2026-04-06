#!/bin/bash
set -e

ENV=$1

if [ -z "$ENV" ]; then
  echo "Usage: bash scripts/setup-env.sh <環境名>"
  exit 1
fi

# GA setup.js
cp "packages/web/env/setup/${ENV}.js" packages/web/public/setup.js

echo "Setup completed for: ${ENV}"
