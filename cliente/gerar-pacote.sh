#!/bin/bash
set -euo pipefail

AQUI=$(cd "$(dirname "$0")" && pwd)
RAIZ=$(cd "$AQUI/../.." && pwd)
DIST="$AQUI/dist"
PACOTE="$DIST/stockflow-cliente"

for repo in Back-end Front-end; do
  [ -d "$RAIZ/$repo" ] || { echo "Repositório $repo não encontrado em $RAIZ"; exit 1; }
done

rm -rf "$DIST"
mkdir -p "$PACOTE"

docker build -t stockflow-backend:cliente "$RAIZ/Back-end"
docker build -t stockflow-web:cliente "$RAIZ/Front-end"
docker pull mysql:8.0

docker save stockflow-backend:cliente stockflow-web:cliente mysql:8.0 | gzip > "$PACOTE/imagens.tar.gz"

cp "$AQUI/docker-compose.yml" "$AQUI/nginx.conf" "$AQUI/.env.example" "$AQUI/redefinir-senha-admin.sql" "$PACOTE/"
cp "$AQUI/instalar.bat" "$AQUI/iniciar.bat" "$AQUI/parar.bat" "$AQUI/backup.bat" "$AQUI/redefinir-senha-admin.bat" "$PACOTE/"
{ tr -d '\r' < "$RAIZ/Back-end/init.sql"; tr -d '\r' < "$AQUI/limpar-dados-exemplo.sql"; } > "$PACOTE/init.sql"

docker run --rm --user root --entrypoint sh -v "$AQUI/manual":/manual:ro -v "$PACOTE":/saida zenika/alpine-chrome:124 -c \
  'apk add --no-cache -q font-noto >/dev/null && chromium-browser --no-sandbox --headless --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="/saida/Manual de Instalacao - StockFlow.pdf" file:///manual/manual-instalacao.html'

(cd "$DIST" && tar -czf stockflow-cliente.tar.gz stockflow-cliente)
echo "Pacote gerado: $DIST/stockflow-cliente.tar.gz"
