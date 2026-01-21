$metrics = @"
# TYPE bilhetica_zabbix_problem gauge
bilhetica_zabbix_problem{env="prod",domain="servers",host="sigab-app-01",severity="critical"} 0
bilhetica_zabbix_problem{env="prod",domain="servers",host="sigab-db-01",severity="critical"} 0
bilhetica_zabbix_problem{env="prod",domain="network",host="core-sw-01",severity="critical"} 0
bilhetica_zabbix_problem{env="prod",domain="network",host="edge-fw-01",severity="critical"} 0
# TYPE bilhetica_dynatrace_problem gauge
bilhetica_dynatrace_problem{env="prod",mz="SIGAB",service="sigab-api",severity="critical"} 0
bilhetica_dynatrace_problem{env="prod",mz="SIGAB",service="sigab-web",severity="critical"} 0
"@

Invoke-RestMethod -Uri "http://localhost:9091/metrics/job/bilhetica_demo" -Method Post -Body (($metrics -replace "`r`n","`n") + "`n") -ContentType "text/plain"
Write-Host "OK: métricas de teste enviadas (tudo a 0)."