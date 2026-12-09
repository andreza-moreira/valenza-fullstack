#!/usr/bin/env bash
# Atualiza o sistema na EC2: baixa o codigo novo do GitHub e reconstroi os contêineres.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  echo "ERRO: arquivo .env nao encontrado. Crie com: cp .env.example .env && nano .env"
  exit 1
fi

git pull --ff-only
docker compose up -d --build
docker image prune -f
docker compose ps
