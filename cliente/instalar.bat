@echo off
cd /d "%~dp0"
docker version >/dev/null 2>&1 || (echo Docker nao encontrado. Instale e abra o Docker Desktop antes de continuar. & pause & exit /b 1)
if not exist .env (
  copy .env.example .env >nul
  echo Arquivo .env criado. Troque as senhas, salve, feche o Bloco de Notas e rode instalar.bat de novo.
  notepad .env
  exit /b 0
)
echo Carregando as imagens, pode levar alguns minutos...
docker load -i imagens.tar.gz || (pause & exit /b 1)
docker compose up -d || (pause & exit /b 1)
echo.
echo StockFlow instalado. Acesse http://localhost no navegador.
pause
