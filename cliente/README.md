# Entrega local (máquina do cliente)

Pacote para rodar o StockFlow num computador do cliente, sem AWS: MySQL, backend e frontend em Docker Compose. O backend sobe com o profile `prod,cliente`:

- sem RabbitMQ: e-mails e processamento de imagem rodam no próprio backend, em segundo plano;
- sem Redis: o cache fica em memória (Caffeine);
- sem S3: imagens e notas ficam no volume `arquivos` (disco local).

A entrega da faculdade (AWS) continua em `prod/`, com RabbitMQ, Redis (ElastiCache), S3 e a observabilidade.

## Gerar o pacote

Requisitos: Linux ou WSL com Docker, e os repositórios `Back-end` e `Front-end` ao lado do `DevOps` (mesma pasta pai), na branch que vai ser entregue.

```bash
bash cliente/gerar-pacote.sh
```

Gera `cliente/dist/stockflow-cliente.tar.gz` (~500 MB), com:

| Arquivo | Origem |
|---|---|
| `imagens.tar.gz` | Imagens `stockflow-backend:cliente`, `stockflow-web:cliente` e `mysql:8.0` (instalação sem internet) |
| `init.sql` | `Back-end/init.sql` + `limpar-dados-exemplo.sql` (banco começa sem os dados de exemplo) |
| `Manual de Instalacao - StockFlow.pdf` | Gerado de `manual/manual-instalacao.html` com Chrome headless |
| `docker-compose.yml`, `nginx.conf`, `.env.example` | Esta pasta |
| `instalar.bat`, `iniciar.bat`, `parar.bat`, `backup.bat`, `redefinir-senha-admin.bat` (+ `.sql`) | Esta pasta |

O manual do cliente é editado em `manual/manual-instalacao.html` (abre direto no navegador; o PDF é gerado no empacotamento).

## Atualizações

O `init.sql` só roda na primeira subida do MySQL (volume vazio). Se uma versão nova mudar o esquema do banco, mande junto um script de migração e as instruções; o `instalar.bat` sozinho não altera tabelas existentes.
