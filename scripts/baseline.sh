#!/usr/bin/env bash
# Baseline: recupera os metadados da PRODUCAO para o branch principal.
# Rodar UMA vez, antes do primeiro work item, por quem tem acesso de leitura a metadados na producao.
#
# Uso: ./scripts/baseline.sh <alias-da-producao>
# Ex.: sf org login web --alias cliente-prod && ./scripts/baseline.sh cliente-prod

set -euo pipefail

ORG_ALIAS="${1:?Informe o alias da org de producao}"

git checkout main
git pull

sf project retrieve start \
  --manifest manifest/package.xml \
  --target-org "$ORG_ALIAS" \
  --ignore-conflicts

git add force-app
git commit -m "chore: baseline da producao ($(date +%Y-%m-%d))"
git push origin main

echo "Baseline concluida. Sincronize os branches de estagio no DevOps Center antes de liberar os work items."
