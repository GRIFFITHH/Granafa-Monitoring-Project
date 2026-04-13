#!/usr/bin/env bash
set -euo pipefail

if [ ! -f .env ]; then
  cp .env.example .env
  echo ".env created from .env.example"
  echo "Edit .env with your target DB connection info."
else
  echo ".env already exists"
fi
