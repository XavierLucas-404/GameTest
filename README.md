# 📖 Leitura Rápida - Speed Reading App

Aplicativo Flutter de leitura rápida com sistema RSVP (Rapid Serial Visual Presentation) e competição online através de ranking e gamificação.

## 🎯 Sobre o Projeto

O app permite que usuários desenvolvam suas habilidades de leitura rápida através do método RSVP, que apresenta palavras uma de cada vez no centro da tela, eliminando movimentos oculares desnecessários e aumentando a velocidade de processamento de informação.

### Principais Funcionalidades

- **Leitor RSVP**: Exibe palavras sequencialmente com velocidade ajustável (50-1000 WPM)
- **Controles Avançados**: Play/Pause, navegação palavra a palavra, presets de velocidade
- **Sistema de Ranking**: Competição diária, semanal e mensal com pódio visual
- **Gamificação**: Sistema de conquistas, badges e sequências (streaks)
- **Estatísticas Detalhadas**: Acompanhamento de progresso com gráficos e métricas
- **Tema Adaptável**: Suporte a modo claro e escuro automático

## 🚀 Como Executar

### Pré-requisitos

- Flutter SDK >= 3.2.0
- Dart SDK >= 3.2.0
- Android Studio / VS Code com extensões Flutter
- Emulador ou dispositivo físico

### Instalação

1. Clone o repositório:
```bash
git clone <url-do-repositorio>
cd testeprojetoxavier
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute o aplicativo:
```bash
flutter run
```

### Comandos Úteis

```bash
flutter doctor                 # Verificar configuração do ambiente
flutter devices                # Listar dispositivos disponíveis
flutter run -d <device_id>     # Executar em dispositivo específico
flutter build apk              # Gerar APK para Android
flutter build ios              # Gerar build para iOS
```

## 🐳 Executar com Docker

### Pré-requisitos Docker

- Docker Desktop instalado
- Docker Compose

### Instruções Docker

**Opção 1: Script Automático (Recomendado para Windows)**

```powershell
.\run-docker.bat
```

Ou no PowerShell:
```powershell
.\run-docker.ps1
```

**Opção 2: Comandos Manuais**

1. Certifique-se de estar no diretório do projeto:
```bash
cd C:\Users\Marco Tulio\Documents\testeprojetoxavier
```

2. Build e execute o container:
```bash
docker-compose up --build
```

3. Acesse no navegador:
```
http://localhost:8080
```

### Comandos Docker Úteis

```bash
docker-compose up --build      # Build e iniciar
docker-compose up -d           # Iniciar em background
docker-compose down            # Parar e remover containers
docker-compose logs -f         # Ver logs em tempo real
docker-compose restart         # Reiniciar containers
```

### Informações Docker

- **Porta**: 8080 (mapeada para porta 80 do container)
- **Servidor Web**: Nginx Alpine
- **Build**: Multi-stage (Flutter build + Nginx serve)
- **Tamanho**: ~150MB (otimizado com Alpine Linux)
- **Plataforma**: Flutter Web

A aplicação rodará como um Progressive Web App (PWA) acessível pelo navegador, mantendo todas as funcionalidades do aplicativo.

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                          # Ponto de entrada e navegação principal
├── data/
│   └── models/
│       └── reading_stats.dart         # Models e dados mockados
├── features/
│   ├── home/
│   │   └── home_screen.dart           # Tela inicial com estatísticas
│   ├── speed_reading/
│   │   ├── speed_reading_controller.dart  # Lógica RSVP com ChangeNotifier
│   │   └── speed_reading_screen.dart      # Interface do leitor
│   ├── profile/
│   │   └── profile_screen.dart        # Perfil do usuário e conquistas
│   └── leaderboard/
│       └── leaderboard_screen.dart    # Ranking competitivo
```

### Arquitetura

- **State Management**: ChangeNotifier para controle de leitura
- **Design Pattern**: Feature-first organization
- **UI Framework**: Material Design 3
- **Navigation**: Bottom Navigation Bar + Navigator 2.0

## 🎮 Funcionalidades Detalhadas

### Leitor RSVP

- Velocidade configurável de 50 a 1000 palavras por minuto
- 4 presets rápidos: Lento (150), Normal (250), Rápido (400), Muito Rápido (600)
- Controles: Play/Pause, Próxima/Anterior palavra, Stop/Reiniciar
- Barra de progresso visual em tempo real
- Contador de palavras lidas na sessão
- Guias visuais de foco para melhor concentração
- Transições suaves entre palavras com AnimatedSwitcher

### Tela de Início

- Cards com estatísticas do dia: palavras lidas, velocidade média, tempo de leitura
- Sequência de dias consecutivos (streak)
- Progresso semanal com barra visual
- Botão de ação para iniciar leitura rápida

### Ranking

- Filtros por período: Dia, Semana, Mês
- Pódio visual para Top 3 (ouro, prata, bronze)
- Lista completa de participantes
- Destaque visual para posição do usuário atual
- Sistema de ligas com promoção/rebaixamento

### Perfil

- Avatar e informações do usuário
- Badge da liga atual
- Estatísticas: Esta Semana, Este Mês, Total
- Indicador de sequência (streak)
- Grid com 6 conquistas
- Gráfico de atividade dos últimos 7 dias

### Conquistas Disponíveis

- 🌟 **Iniciante**: Complete sua primeira leitura
- ⚡ **Veloz**: Leia a 400 WPM ou mais
- 🔥 **Sequência 7**: Leia por 7 dias consecutivos
- 📚 **10k Palavras**: Leia 10.000 palavras
- 🏆 **Top 100**: Entre no Top 100 do ranking
- 👑 **Expert**: Leia a 800 WPM ou mais

## 🎨 Design e UX

- Material Design 3 com componentes modernos
- Tema claro e escuro com adaptação automática
- Cards com elevação e bordas arredondadas (radius 16)
- Cores temáticas: Blue para tema claro, Amber para tema escuro
- Animações suaves e transições polidas
- Interface 100% em português brasileiro

## 📊 Dados Mockados (MVP)

Para fins de demonstração, o aplicativo utiliza dados simulados:

- **Usuário**: "Usuário Demo", Liga Ouro, Rank #42
- **Estatísticas**: 2.450 palavras hoje, 15.680 esta semana
- **Velocidade média**: 320 WPM
- **Streak**: 7 dias consecutivos
- **Conquistas**: 4/6 desbloqueadas
- **Ranking**: Top 5 com nomes e pontuações fictícias

## 🗺️ Roadmap - Próximas Fases

### Fase 2: Backend e Persistência
- [ ] Integração com Firebase Authentication
- [ ] Cloud Firestore para estatísticas reais
- [ ] Sincronização em tempo real do ranking
- [ ] Sistema de login (Google, Apple, Email)
- [ ] Backup automático de progresso

### Fase 3: Upload de Conteúdo
- [ ] Suporte a upload de arquivos PDF
- [ ] Extração de texto com Syncfusion Flutter PDF
- [ ] Biblioteca pessoal de documentos
- [ ] Marcadores e resumo de leitura
- [ ] Compartilhamento de textos

### Fase 4: Gamificação Avançada
- [ ] Sistema de ligas automático com temporadas
- [ ] Desafios diários e semanais
- [ ] Recompensas e badges personalizados
- [ ] Sistema de níveis e XP
- [ ] Notificações push para engajamento
- [ ] Streaks com recompensas progressivas

### Fase 5: Features Sociais
- [ ] Sistema de amigos
- [ ] Desafios entre usuários
- [ ] Compartilhamento de conquistas
- [ ] Feed de atividades
- [ ] Grupos de leitura
- [ ] Chat e comentários

### Fase 6: Monetização
- [ ] Plano Premium com recursos avançados
- [ ] Remoção de anúncios
- [ ] Conteúdo exclusivo
- [ ] Estatísticas avançadas
- [ ] Temas personalizados

## 🛠️ Tecnologias Utilizadas

- **Flutter**: Framework de desenvolvimento multiplataforma
- **Dart**: Linguagem de programação
- **Material Design 3**: Sistema de design
- **ChangeNotifier**: Gerenciamento de estado

### Dependências Planejadas (Futuras)

```yaml
# Autenticação e Backend
firebase_core: ^2.24.0
firebase_auth: ^4.15.0
cloud_firestore: ^4.13.0

# State Management
flutter_riverpod: ^2.4.0

# Arquivos e PDF
file_picker: ^6.1.0
syncfusion_flutter_pdf: ^24.1.0
```

## 📱 Compatibilidade

- **Android**: 5.0 (API 21) ou superior
- **iOS**: 12.0 ou superior
- **Web**: Chrome, Firefox, Safari (em desenvolvimento)
- **Desktop**: Windows, macOS, Linux (planejado)

## 🤝 Contribuindo

Contribuições são bem-vindas! Para contribuir:

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/MinhaFeature`)
3. Commit suas mudanças (`git commit -m 'Adiciona MinhaFeature'`)
4. Push para a branch (`git push origin feature/MinhaFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo LICENSE para mais detalhes.

## 👨‍💻 Autor

Desenvolvido como projeto de demonstração de capacidades Flutter.

## 📞 Suporte

Para dúvidas ou sugestões, abra uma issue no repositório.

---

**Status**: MVP Funcional ✅  
**Versão**: 1.0.0  
**Última atualização**: Janeiro 2026
