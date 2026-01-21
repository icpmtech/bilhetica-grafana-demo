try {
    Invoke-RestMethod -Uri "http://localhost:9091/metrics/job/bilhetica_demo" -Method Delete
    Write-Host "Reset: métricas do job bilhetica_demo removidas do Pushgateway."
} catch {
    Write-Host "Erro ao fazer reset (talvez já esteja vazio): $_"
}