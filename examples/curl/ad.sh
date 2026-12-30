#!/usr/bin/env bash
# MotoScout24 Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/motoscout24/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.motoscout24.ch/de/d/yamaha-t-max-tech-max-xp-560-21088961
