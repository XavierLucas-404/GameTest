# 🐳 Documentação Docker - Leitura Rápida

Este documento explica como executar o aplicativo Flutter no Docker usando Flutter Web.

## 📋 Arquivos Docker

### Dockerfile
Build multi-stage que:
1. **Stage 1 (build-env)**: Instala Flutter SDK, compila o app para web
2. **Stage 2 (nginx)**: Serve os arquivos estáticos com Nginx Alpine

### docker-compose.yml
Orquestra o container com:
- Porta 8080 exposta (mapeada para 80 interno)
- Timezone configurado para São Paulo
- Restart automático

### nginx.conf
Configuração do servidor web com:
- Roteamento SPA (Single Page Application)
- Cache de assets estáticos (1 ano)
- Compressão Gzip habilitada
- Otimizações de performance

### .dockerignore
Exclui do build:
- Arquivos de configuração de IDE
- Cache do Flutter
- Arquivos de build anteriores
- Documentação

### Scripts de Execução
- **run-docker.bat**: Para Command Prompt
- **run-docker.ps1**: Para PowerShell

## 🚀 Início Rápido

### 1. Verificar Pré-requisitos

Certifique-se de que o Docker Desktop está instalado e rodando:

```powershell
docker --version
docker-compose --version
```

### 2. Executar Aplicação

**Método 1 - Script BAT (mais simples):**
```cmd
run-docker.bat
```

**Método 2 - Docker Compose direto:**
```bash
docker-compose up --build
```

**Método 3 - Em background:**
```bash
docker-compose up -d --build
```

### 3. Acessar Aplicação

Abra no navegador:
```
http://localhost:8080
```

## 🛠️ Comandos Úteis

### Build e Execução
```bash
docker-compose build              # Apenas build
docker-compose up                 # Iniciar (usa cache)
docker-compose up --build         # Build + iniciar
docker-compose up -d              # Iniciar em background
```

### Gerenciamento
```bash
docker-compose down               # Parar e remover containers
docker-compose stop               # Apenas parar
docker-compose start              # Reiniciar containers parados
docker-compose restart            # Reiniciar containers
```

### Logs e Debug
```bash
docker-compose logs               # Ver todos os logs
docker-compose logs -f            # Seguir logs em tempo real
docker-compose logs --tail=100    # Últimas 100 linhas
docker ps                         # Listar containers rodando
docker images                     # Listar imagens
```

### Limpeza
```bash
docker-compose down -v            # Remover containers e volumes
docker system prune -a            # Limpar tudo (CUIDADO!)
docker image prune                # Remover imagens não usadas
```

## 🔍 Troubleshooting

### Problema: "Docker não encontrado"
**Solução**: Instale o Docker Desktop:
- Windows: https://www.docker.com/products/docker-desktop/
- Reinicie após instalação

### Problema: "Cannot connect to Docker daemon"
**Solução**: Inicie o Docker Desktop
- Procure o ícone da baleia na bandeja do sistema
- Aguarde aparecer "Docker Desktop is running"

### Problema: "Port 8080 is already allocated"
**Solução 1**: Pare o processo que está usando a porta:
```powershell
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

**Solução 2**: Mude a porta no docker-compose.yml:
```yaml
ports:
  - "3000:80"  # Agora acesse em localhost:3000
```

### Problema: Build demora muito
**Solução**: 
- Primeira build pode levar 10-15 minutos (baixa Flutter SDK completo)
- Builds subsequentes são muito mais rápidos (usa cache)
- Verifique o .dockerignore para otimizar

### Problema: "Error: flutter build failed"
**Solução**: Verifique se os arquivos estão corretos:
```bash
docker-compose down
docker-compose build --no-cache
docker-compose up
```

## 📊 Informações Técnicas

### Portas
- **Host**: 8080
- **Container**: 80
- **Protocolo**: HTTP

### Imagens
- **Base Build**: debian:latest (~100MB)
- **Base Serve**: nginx:alpine (~25MB)
- **Final**: ~150-200MB (otimizado)

### Performance
- **Gzip**: Habilitado para text/css/js
- **Cache**: 1 ano para assets estáticos
- **SPA Routing**: Configurado para Flutter

### Volumes
Nenhum volume persistente necessário (aplicação stateless no MVP)

## 🔄 Processo de Build

1. **Download Flutter SDK** (~1GB, apenas primeira vez)
2. **Flutter Doctor** (verifica instalação)
3. **Flutter Upgrade** (garante versão estável)
4. **Copy pubspec.yaml** (para cache de dependências)
5. **Flutter pub get** (baixa dependências Dart)
6. **Copy source code** (código da aplicação)
7. **Flutter build web --release** (compila para produção)
8. **Copy para Nginx** (arquivos estáticos)
9. **Configurar Nginx** (servidor web)
10. **Expose port 80** (porta do container)

## 📝 Notas Importantes

### Limitações da Versão Web
- Não suporta notificações push nativas
- Performance pode variar entre navegadores
- Alguns gestos touch podem ter comportamento diferente
- Arquivos locais requerem file picker web

### Recomendações
- Use navegadores modernos (Chrome, Firefox, Edge)
- Habilite JavaScript
- Para desenvolvimento, use `flutter run -d chrome`
- Para produção, use este Docker setup

### Próximos Passos (Futuro)
- [ ] HTTPS com certificado SSL
- [ ] Build otimizado para produção
- [ ] Deploy em cloud (AWS, GCP, Azure)
- [ ] CI/CD automático
- [ ] Monitoring e logs centralizados
- [ ] Kubernetes para escalabilidade

## 🌐 Deploy em Produção

Para deploy em servidor:

```bash
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
```

Crie `docker-compose.prod.yml`:
```yaml
version: '3.8'
services:
  leitura-rapida:
    restart: always
    environment:
      - NODE_ENV=production
```

## 📞 Suporte

Problemas com Docker? Verifique:
1. Docker Desktop está rodando
2. Portas não estão em conflito
3. Espaço em disco suficiente (>5GB)
4. Internet estável (para download do Flutter)

Para mais ajuda, abra uma issue no repositório.
