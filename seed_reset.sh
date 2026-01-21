#!/usr/bin/env bash
set -euo pipefail
curl -s -X DELETE http://localhost:9091/metrics/job/bilhetica_demo >/dev/null
echo "Reset: métricas do job bilhetica_demo removidas do Pushgateway."
