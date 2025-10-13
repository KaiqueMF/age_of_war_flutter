# 📦 Setup do Repositório GitHub

O código está pronto e commitado localmente! Agora você precisa criar o repositório no GitHub e fazer o push.

## 🚀 Passos para Publicar no GitHub

### Opção 1: Criação Manual no GitHub (Recomendado)

1. **Acesse o GitHub** e faça login em https://github.com

2. **Crie um novo repositório:**
   - Clique no botão "+" no canto superior direito
   - Selecione "New repository"
   - Nome do repositório: `age_of_war_flutter`
   - Descrição: `Age of War game built with Flutter Flame engine - A strategy game where you defend your base and evolve through eras`
   - Marque como **Public** (público)
   - **NÃO** inicialize com README, .gitignore ou license (já temos esses arquivos)
   - Clique em "Create repository"

3. **Conecte o repositório local ao remoto:**

   ```bash
   cd /home/ubuntu/age_of_war_flutter
   
   # Adicione o remote (substitua 'KaiqueMF' pelo seu username se necessário)
   git remote add origin https://github.com/KaiqueMF/age_of_war_flutter.git
   
   # Renomeie a branch para main (opcional, mas recomendado)
   git branch -M main
   
   # Faça o push
   git push -u origin main
   ```

4. **Pronto!** Seu repositório está publicado em:
   `https://github.com/KaiqueMF/age_of_war_flutter`

### Opção 2: Usando GitHub CLI

Se você tiver o GitHub CLI instalado:

```bash
cd /home/ubuntu/age_of_war_flutter

# Crie o repositório e faça o push automaticamente
gh repo create age_of_war_flutter --public --source=. --remote=origin --push

# Adicione a descrição
gh repo edit --description "Age of War game built with Flutter Flame engine - A strategy game where you defend your base and evolve through eras"
```

## ✅ Verificação

Após o push, verifique se:

- [ ] Todos os arquivos foram enviados
- [ ] O README.md é exibido corretamente
- [ ] A estrutura de pastas está correta
- [ ] O repositório está público

## 🔗 URL do Repositório

Após criar e fazer push, a URL será:

**https://github.com/KaiqueMF/age_of_war_flutter**

## 📝 Comandos Git Úteis

```bash
# Ver status dos arquivos
git status

# Ver histórico de commits
git log --oneline

# Ver remote configurado
git remote -v

# Fazer push de mudanças futuras
git add .
git commit -m "Sua mensagem de commit"
git push
```

## 🎮 Compartilhar com Outros

Após publicar, outras pessoas podem clonar e executar o jogo:

```bash
# Clonar o repositório
git clone https://github.com/KaiqueMF/age_of_war_flutter.git

# Entrar na pasta
cd age_of_war_flutter

# Instalar dependências
flutter pub get

# Executar o jogo
flutter run
```

## 🐛 Solução de Problemas

### Erro de autenticação ao fazer push

Se você receber erro de autenticação:

1. Use um Personal Access Token (PAT) em vez de senha
2. Gere um token em: GitHub Settings > Developer settings > Personal access tokens > Tokens (classic)
3. Selecione o escopo `repo`
4. Use o token como senha ao fazer push

### Repositório já existe

Se você já tinha criado o repositório antes:

```bash
# Force push (CUIDADO: sobrescreve o repositório remoto)
git push -u origin main --force
```

---

**Tudo pronto! Seu jogo Age of War está pronto para ser compartilhado! 🎉**
