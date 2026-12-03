@echo off
cd /d "%~dp0"
docker version >nul 2>&1 || (echo Docker nao encontrado. Abra o Docker Desktop e tente de novo. & pause & exit /b 1)
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HHmm"') do set DATA=%%i
set PASTA=backups\%DATA%
mkdir "%PASTA%" 2>nul
echo Copiando o banco de dados...
docker compose exec -T mysql sh -c "mysqldump -uroot -p\"$MYSQL_ROOT_PASSWORD\" --single-transaction --routines stockflow > /tmp/banco.sql" || (echo Falha no backup do banco. & pause & exit /b 1)
docker compose cp mysql:/tmp/banco.sql "%PASTA%\banco.sql" || (pause & exit /b 1)
echo Copiando imagens e notas...
docker compose cp backend:/data/arquivos "%PASTA%\arquivos" || (pause & exit /b 1)
echo.
echo Backup concluido em %CD%\%PASTA%
echo Copie essa pasta para um pen drive, HD externo ou nuvem.
pause
