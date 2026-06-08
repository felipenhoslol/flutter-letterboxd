## 📖 Manual de Instruções e Configuração

Este projeto foi estendido para utilizar o **Supabase** como backend para autenticação de usuários e armazenamento dos dados de filmes em tempo real. A interface adota uma estética retrô inspirada nos portais dos anos 2000, com paleta de cores vinho e preto quente, bordas bem marcadas e botões retos.

### 🛠️ Pré-requisitos
* Ter o **Flutter SDK** instalado na máquina.
* Navegador de internet (como o Google Chrome) para executar no ambiente Web, ou emulador correspondente.

### ⚡ Passo 1: Executar o Script SQL no Supabase
Para estruturar o banco de dados e inserir os 20 filmes padrão:
1. Acesse o console do seu projeto no **Supabase**.
2. Clique em **SQL Editor** no menu lateral esquerdo.
3. Clique em **New Query**, copie e cole todo o conteúdo do arquivo [supabase_setup.md](file:///C:/Users/55988051898/.gemini/antigravity-ide/brain/e72d8b9c-b591-45f0-a9e2-2cedf90e80cb/supabase_setup.md) e clique em **Run**.

### ✉️ Passo 2: Desativar Confirmação de E-mail (Recomendado para Testes)
Para criar e acessar as contas imediatamente sem precisar de um e-mail real para validação:
1. No painel do seu Supabase, clique em **Authentication** no menu esquerdo.
2. Acesse **Providers** ➔ **Email**.
3. Desative a opção **"Confirm email"** (ou *"Enable email confirmations"*).
4. Clique em **Save**.

### 🚀 Passo 3: Executar o Aplicativo
1. Abra o terminal na raiz do projeto e instale as dependências:
   ```bash
   flutter pub get
   ```
2. Execute o projeto no navegador:
   ```bash
   flutter run -d chrome
   ```
   *(Nota: Se o app já estiver rodando, interrompa-o com `q` no terminal e inicie novamente para registrar os novos plugins web).*

---

## 👥 Créditos

Desenvolvido por:
* **Luiz Felipe Leite**
* **Samuel Henrique**
