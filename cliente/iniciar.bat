@echo off
cd /d "%~dp0"
docker compose up -d || (pause & exit /b 1)
echo StockFlow no ar: http://localhost
pause
