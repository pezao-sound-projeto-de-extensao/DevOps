@echo off
cd /d "%~dp0"
docker version >nul 2>&1 || (echo Docker nao encontrado. Abra o Docker Desktop e tente de novo. & pause & exit /b 1)
echo A senha do adm@email.com vai voltar a ser: senha
set /p OK=Confirma? (S/N)
if /i not "%OK%"=="S" exit /b 0
docker compose cp redefinir-senha-admin.sql mysql:/tmp/redefinir.sql || (pause & exit /b 1)
docker compose exec -T mysql sh -c "mysql -uroot -p\"$MYSQL_ROOT_PASSWORD\" stockflow < /tmp/redefinir.sql" || (pause & exit /b 1)
echo Pronto. Entre com adm@email.com / senha e troque a senha em seguida.
pause
