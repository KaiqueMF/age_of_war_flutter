# 🎮 Age of War - Flutter Edition

Um jogo de estratégia épico construído com Flutter e Flame engine, inspirado no clássico Age of War. Defenda sua base, crie unidades, construa torres e evolua através das eras para conquistar o inimigo!

![Age of War](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Flame](https://img.shields.io/badge/Flame-FF6D00?style=for-the-badge&logo=firebase&logoColor=white)

## 📖 Descrição

Age of War é um jogo de defesa e estratégia onde você deve:
- 🏰 Defender sua base contra ondas inimigas
- ⚔️ Criar unidades para atacar a base inimiga
- 🗼 Construir torres de defesa estratégicas
- ⭐ Ganhar XP para evoluir através das eras
- 💰 Gerenciar sua economia para maximizar seu poder
- 💥 Usar ataques especiais devastadores

## ✨ Características Implementadas

### 🎯 Mecânicas do Jogo
- ✅ Sistema completo de bases com barras de vida
- ✅ Sistema de unidades (9 tipos diferentes)
- ✅ Sistema de torres de defesa (7 tipos diferentes)
- ✅ Sistema de combate corpo a corpo e à distância
- ✅ Sistema de projéteis
- ✅ Sistema de progressão/XP
- ✅ Sistema de economia (ganhar e gastar dinheiro)
- ✅ IA inimiga adaptativa com 3 níveis de dificuldade
- ✅ 2 ataques especiais (Raining Rocks e Artillery Strike)

### 🏛️ Eras Implementadas

#### 1. **Stone Age** (Era da Pedra)
**Unidades:**
- **Clubman** - Guerreiro básico com taco
- **Slinger** - Atirador de pedras a longa distância
- **Caveman** - Homem das cavernas rápido e barato
- **Dinosaur** - Criatura poderosa e resistente

**Torres:**
- **Rock Thrower** - Atira pedras nos inimigos
- **Wooden Spikes** - Espinhos de madeira para defesa próxima
- **Stone Wall** - Muro de pedra resistente

#### 2. **Castle Age** (Era Medieval)
**Unidades:**
- **Swordsman** - Espadachim medieval forte
- **Archer** - Arqueiro com longo alcance
- **Pikeman** - Lanceiro com alcance médio
- **Knight** - Cavaleiro poderoso e rápido
- **Catapult** - Catapulta de cerco com alto dano

**Torres:**
- **Arrow Tower** - Torre de arqueiros
- **Cannon Tower** - Torre com canhão potente
- **Guard Tower** - Torre de guarda balanceada
- **Stone Fortress** - Fortaleza extremamente resistente

### 🎮 Ataques Especiais

1. **Raining Rocks** 💎
   - Disponível em: Stone Age
   - Custo: $150
   - Dano em área com chuva de pedras
   - Cooldown: 30 segundos

2. **Artillery Strike** 🚀
   - Disponível em: Castle Age
   - Custo: $200
   - Bombardeio devastador
   - Cooldown: 30 segundos

### 📱 Interfaces

- ✅ Menu principal com opções
- ✅ Tela de seleção de dificuldade (Fácil, Médio, Difícil)
- ✅ UI do jogo com informações em tempo real
- ✅ Tela de vitória/derrota
- ✅ Mock de anúncios (placeholder visual)

## 🛠️ Tecnologias Utilizadas

- **Flutter** - Framework de desenvolvimento mobile
- **Flame** - Game engine para Flutter
- **Dart** - Linguagem de programação

## 📋 Pré-requisitos

Antes de começar, certifique-se de ter instalado:

1. **Flutter SDK** (3.0.0 ou superior)
   - [Guia de instalação oficial](https://docs.flutter.dev/get-started/install)
   
2. **Android Studio** ou **Xcode** (para iOS)
   - Android Studio para desenvolvimento Android
   - Xcode para desenvolvimento iOS (apenas macOS)

3. **Git**
   - Para clonar o repositório

## 🚀 Instalação

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/age_of_war_flutter.git
cd age_of_war_flutter
```

### 2. Instale as dependências

```bash
flutter pub get
```

### 3. Verifique sua instalação do Flutter

```bash
flutter doctor
```

Certifique-se de que todos os componentes necessários estão instalados corretamente.

## ▶️ Como Executar

### No Emulador/Simulador

1. **Inicie um emulador Android ou simulador iOS**

   Android:
   ```bash
   # Liste os emuladores disponíveis
   flutter emulators
   
   # Inicie um emulador
   flutter emulators --launch <emulator_id>
   ```

   iOS (macOS apenas):
   ```bash
   open -a Simulator
   ```

2. **Execute o aplicativo**

   ```bash
   flutter run
   ```

### Em Dispositivo Físico

1. **Ative o modo desenvolvedor no seu dispositivo**
   - Android: Configurações > Sobre o telefone > Toque 7x em "Número da versão"
   - iOS: Conecte o dispositivo e confie no computador

2. **Execute o aplicativo**

   ```bash
   flutter run
   ```

## 📁 Estrutura do Projeto

```
age_of_war_flutter/
├── lib/
│   ├── components/          # Componentes do jogo
│   │   ├── base/           # Base do jogador e inimigo
│   │   ├── units/          # Unidades de combate
│   │   ├── towers/         # Torres de defesa
│   │   └── projectiles/    # Projéteis e ataques especiais
│   ├── game/               # Lógica principal do jogo
│   │   ├── age_of_war_game.dart  # Motor do jogo
│   │   └── game_state.dart       # Estado do jogo
│   ├── models/             # Modelos de dados
│   │   ├── game_enums.dart       # Enumerações
│   │   ├── unit_config.dart      # Configurações de unidades
│   │   └── tower_config.dart     # Configurações de torres
│   ├── screens/            # Telas da aplicação
│   │   ├── menu/           # Menus
│   │   │   ├── main_menu_screen.dart
│   │   │   └── difficulty_screen.dart
│   │   └── game/           # Tela de jogo
│   │       ├── game_screen.dart
│   │       └── game_ui_overlay.dart
│   ├── utils/              # Utilitários
│   │   └── game_constants.dart   # Constantes do jogo
│   └── main.dart           # Ponto de entrada
├── android/                # Configuração Android
├── ios/                    # Configuração iOS
├── pubspec.yaml           # Dependências do projeto
└── README.md              # Este arquivo
```

## 🎮 Como Jogar

### Objetivo
Destrua a base inimiga antes que destruam a sua!

### Controles

1. **Criar Unidades**
   - Toque nos botões de unidades na parte inferior da tela
   - Cada unidade tem um custo em dinheiro
   - As unidades avançam automaticamente e atacam inimigos

2. **Construir Torres**
   - Toque em "Build Tower" para abrir o menu de torres
   - Você pode construir até 3 torres
   - Torres defendem automaticamente sua base

3. **Ataques Especiais**
   - Use "Raining Rocks" ou "Artillery Strike"
   - Ataques especiais têm cooldown de 30 segundos
   - Causam dano massivo em área

4. **Evolução**
   - Ganhe XP destruindo unidades inimigas
   - Ao atingir 500 XP, evolua para Castle Age
   - Novas unidades e torres ficam disponíveis

### Dicas Estratégicas

💡 **Economia**: Gerencie bem seu dinheiro. Você ganha dinheiro passivamente e ao destruir inimigos.

💡 **Defesa**: Construa torres cedo para defender sua base de rushes inimigos.

💡 **Timing**: Use ataques especiais quando há muitas unidades inimigas agrupadas.

💡 **Balanceamento**: Combine unidades corpo a corpo com unidades à distância para melhor efetividade.

💡 **Evolução**: Priorize ganhar XP para desbloquear unidades mais poderosas.

## 🎨 Assets Visuais

Os assets visuais são **formas geométricas coloridas** (placeholders):
- **Bases**: Retângulos com tetos triangulares
- **Unidades**: Formas ovais com cabeças circulares
- **Torres**: Retângulos com topos diferenciados por era
- **Projéteis**: Círculos coloridos
- **Efeitos especiais**: Círculos expansivos com partículas

Cores diferenciam:
- 🔵 **Azul** para unidades do jogador
- 🔴 **Vermelho** para unidades inimigas
- 🟤 **Marrom** para Stone Age
- ⚫ **Cinza** para Castle Age

## 📊 Níveis de Dificuldade

| Dificuldade | Intervalo de Spawn | Multiplicador de Dinheiro IA |
|-------------|-------------------|----------------------------|
| **Fácil**   | 8 segundos        | 0.8x                       |
| **Médio**   | 5 segundos        | 1.0x                       |
| **Difícil** | 3 segundos        | 1.3x                       |

## 🐛 Problemas Conhecidos

- Assets são placeholders (formas geométricas simples)
- Anúncios são apenas mocks visuais (sem integração real)
- Apenas 2 eras implementadas (de 5 planejadas)

## 🔮 Próximos Passos

### Features Planejadas
- [ ] Implementar 3 eras adicionais (Renaissance, Modern, Future)
- [ ] Adicionar assets gráficos profissionais
- [ ] Integrar sistema de anúncios real (AdMob)
- [ ] Adicionar efeitos sonoros e música
- [ ] Implementar sistema de conquistas
- [ ] Adicionar modo multiplayer
- [ ] Criar sistema de salvamento de progresso
- [ ] Adicionar animações mais complexas
- [ ] Implementar partículas e efeitos visuais avançados
- [ ] Criar tutorial interativo

### Melhorias Técnicas
- [ ] Otimizar performance para dispositivos antigos
- [ ] Adicionar testes unitários e de integração
- [ ] Implementar sistema de analytics
- [ ] Adicionar suporte a diferentes resoluções
- [ ] Melhorar sistema de IA inimiga

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer um fork do projeto
2. Criar uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abrir um Pull Request

## 📄 Licença

Este projeto é um projeto educacional e está disponível para uso livre.

## 👨‍💻 Autor

Desenvolvido como um projeto demonstrativo de Flutter Flame.

## 🙏 Agradecimentos

- Inspirado no jogo original Age of War
- Flutter e Flame community
- Todos os jogadores que testarem o jogo!

## 📞 Suporte

Se você encontrar algum problema ou tiver dúvidas:

1. Verifique a seção de Issues no GitHub
2. Crie uma nova Issue descrevendo o problema
3. Inclua informações sobre seu dispositivo e versão do Flutter

---

**Divirta-se jogando! 🎮🎉**
