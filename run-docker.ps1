Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  Leitura Rapida - Docker Runner" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

$dockerInstalled = Get-Command docker -ErrorAction SilentlyContinue
if (-not $dockerInstalled) {
    Write-Host "ERRO: Docker nao esta instalado ou nao esta no PATH" -ForegroundColor Red
    Write-Host "Baixe o Docker Desktop em: https://www.docker.com/products/docker-desktop/" -ForegroundColor Yellow
    exit 1
}

Write-Host "Verificando status do Docker..." -ForegroundColor Green
docker info 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO: Docker Desktop nao esta rodando" -ForegroundColor Red
    Write-Host "Inicie o Docker Desktop e tente novamente" -ForegroundColor Yellow
    exit 1
}

Write-Host "Docker OK! Iniciando build..." -ForegroundColor Green
Write-Host ""

docker-compose up --build

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Para parar: Ctrl+C" -ForegroundColor Yellow
Write-Host "Acesse: http://localhost:8080" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
