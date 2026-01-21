Bilhética - Grafana Dashboards (Dados de Teste)

1) Arrancar o lab
   - Requisitos: Docker + Docker Compose
   - Na pasta deste pacote:
       docker compose up -d

2) Aceder ao Grafana
   - URL: http://localhost:3000
   - User: admin
   - Pass: admin

3) Injetar dados de teste
   - Estado OK (tudo verde):
       ./seed_ok.sh
   - Estado ALERTA (vermelho):
       ./seed_alert.sh

4) Dashboards
   - Pasta: "Bilhética (Demo)"
   - "Serviço de Bilhética - Overview (Dados de Teste)"
   - Drill-down para:
       * "Bilhética - Zabbix Servidores (SIGAB) (Dados de Teste)"
       * "Bilhética - Zabbix Networking (Dados de Teste)"
       * "Bilhética - Dynatrace Serviços SIGAB (Dados de Teste)"

5) Notas
   - O indicador global faz:
       sum(bilhetica_zabbix_problem{severity="critical",env="$env"}) + sum(bilhetica_dynatrace_problem{severity="critical",env="$env"})
   - Para passar a produção, basta trocar as queries Prometheus pelos vossos data sources (Zabbix/Dynatrace).
