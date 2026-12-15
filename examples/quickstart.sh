#!/usr/bin/env bash
# Free REST calls to the Nursing Home, Home Health and Hospice Data by Ghost Reports API with curl.
set -euo pipefail

curl -sS "https://care.ghostreports.com/api/v1"
echo
curl -sS "https://care.ghostreports.com/api/v1/search?q=fort%20wayne"
echo
