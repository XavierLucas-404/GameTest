@echo off
echo =====================================
echo   Leitura Rapida - Docker Runner
echo =====================================
echo.

where docker >nul 2>nul
if %errorlevel% neq 0 (
    echo ERRO: Docker nao esta instalado ou nao esta no PATH
    echo Baixe o Docker Desktop em: https://www.docker.com/products/docker-desktop/
    pause
    exit /b 1
)

echo Verificando status do Docker...
docker info >nul 2>nul
if %errorlevel% neq 0 (
    echo ERRO: Docker Desktop nao esta rodando
    echo Inicie o Docker Desktop e tente novamente
    pause
    exit /b 1
)

echo Docker OK! Iniciando build...
echo.

docker-compose up --build

echo.
echo =====================================
echo Para parar: Ctrl+C
echo Acesse: http://localhost:8080
echo =====================================
pause
