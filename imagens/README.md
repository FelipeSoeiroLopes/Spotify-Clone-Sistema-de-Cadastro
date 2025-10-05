# 📱 Fluxo Completo das Telas - Spotify Clone

## 🎯 Visão Geral do Sistema

O projeto Spotify Clone possui **8 telas principais** que formam um fluxo completo de cadastro e gerenciamento de usuários, desde o cadastro inicial até a recuperação de senha.

## 📋 Mapeamento das Telas

| Tela | Arquivo | Descrição | Funcionalidade |
|------|---------|-----------|----------------|
| **TELA-1** | `TELA-1.jpg` | Dashboard Principal | Página inicial com opções de cadastro e login |
| **TELA-2** | `TELA-2.jpg` | Etapa 1 - Email e Senha | Primeira etapa do cadastro |
| **TELA-3** | `TELA-3.jpg` | Etapa 2 - Dados Pessoais | Segunda etapa com informações pessoais |
| **TELA-4** | `TELA-4.jpg` | Etapa 3 - Termos e Finalização | Terceira etapa com aceite dos termos |
| **TELA-5** | `TELA-5 CADASTRO NO BANCO.jpg` | Confirmação de Cadastro | Sucesso do cadastro no banco de dados |
| **TELA-6** | `TELA-6.jpg` | Login | Sistema de autenticação |
| **TELA-7** | `TELA-7.jpg` | Esqueci a Senha | Recuperação de senha |
| **TELA-8** | `TELA-8.jpg` | Reset de Senha | Nova senha após recuperação |

## 🔄 Fluxo de Navegação

```
┌─────────────┐
│   TELA-1    │ ← Dashboard Principal
│  Dashboard  │
└─────┬───────┘
      │
      ├─ Cadastrar ──► ┌─────────────┐
      │                │   TELA-2    │ ← Etapa 1: Email/Senha
      │                │   Etapa 1   │
      │                └─────┬───────┘
      │                      │
      │                      ▼ ┌─────────────┐
      │                        │   TELA-3    │ ← Etapa 2: Dados Pessoais
      │                        │   Etapa 2   │
      │                        └─────┬───────┘
      │                              │
      │                              ▼ ┌─────────────┐
      │                                │   TELA-4    │ ← Etapa 3: Termos
      │                                │   Etapa 3   │
      │                                └─────┬───────┘
      │                                      │
      │                                      ▼ ┌─────────────┐
      │                                        │   TELA-5    │ ← Sucesso!
      │                                        │   Sucesso   │
      │                                        └─────────────┘
      │
      └─ Login ──► ┌─────────────┐
                   │   TELA-6    │ ← Login
                   │   Login     │
                   └─────┬───────┘
                         │
                         ├─ Esqueci Senha ──► ┌─────────────┐
                         │                    │   TELA-7    │ ← Recuperação
                         │                    │   Recuperar  │
                         │                    └─────┬───────┘
                         │                          │
                         │                          ▼ ┌─────────────┐
                         │                            │   TELA-8    │ ← Nova Senha
                         │                            │   Reset     │
                         │                            └─────────────┘
                         │
                         └─ Login Bem-sucedido ──► Dashboard Logado
```

## 📱 Detalhamento das Telas

### 🏠 **TELA-1: Dashboard Principal**
- **Arquivo**: `TELA-1.jpg`
- **Descrição**: Página inicial do sistema
- **Elementos**:
  - Logo do Spotify
  - Botão "Criar Conta"
  - Botão "Fazer Login"
  - Design inspirado no Spotify oficial
- **Ações**: Redireciona para cadastro ou login

### 📧 **TELA-2: Etapa 1 - Email e Senha**
- **Arquivo**: `TELA-2.jpg`
- **Descrição**: Primeira etapa do cadastro
- **Campos**:
  - Email (obrigatório)
  - Senha (com validação forte)
- **Validações**:
  - Email válido e único
  - Senha com mínimo 10 caracteres
  - 1 letra + 1 número/caractere especial
- **Ação**: Avança para TELA-3

### 👤 **TELA-3: Etapa 2 - Dados Pessoais**
- **Arquivo**: `TELA-3.jpg`
- **Descrição**: Segunda etapa com informações pessoais
- **Campos**:
  - Nome completo
  - Data de nascimento
  - Gênero
- **Validações**:
  - Idade mínima de 15 anos
  - Campos obrigatórios
- **Ação**: Avança para TELA-4

### ✅ **TELA-4: Etapa 3 - Termos e Finalização**
- **Arquivo**: `TELA-4.jpg`
- **Descrição**: Terceira etapa com aceite dos termos
- **Elementos**:
  - Checkbox de aceite dos termos
  - Política de privacidade
  - Botão "Criar Conta"
- **Validações**:
  - Termos devem ser aceitos
- **Ação**: Finaliza cadastro → TELA-5

### 🎉 **TELA-5: Cadastro Realizado com Sucesso**
- **Arquivo**: `TELA-5 CADASTRO NO BANCO.jpg`
- **Descrição**: Confirmação de cadastro no banco de dados
- **Elementos**:
  - Mensagem de sucesso
  - Confirmação de dados salvos
  - Botão "Fazer Login"
- **Ação**: Redireciona para TELA-6

### 🔐 **TELA-6: Login**
- **Arquivo**: `TELA-6.jpg`
- **Descrição**: Sistema de autenticação
- **Campos**:
  - Email
  - Senha
- **Elementos**:
  - Botão "Entrar"
  - Link "Esqueci minha senha"
  - Link "Criar conta"
- **Ações**: Login ou recuperação de senha

### 🔑 **TELA-7: Esqueci a Senha**
- **Arquivo**: `TELA-7.jpg`
- **Descrição**: Recuperação de senha
- **Campos**:
  - Email para recuperação
- **Elementos**:
  - Botão "Enviar Link"
  - Link "Voltar ao login"
- **Ação**: Envia link → TELA-8

### 🔄 **TELA-8: Reset de Senha**
- **Arquivo**: `TELA-8.jpg`
- **Descrição**: Nova senha após recuperação
- **Campos**:
  - Nova senha
  - Confirmar nova senha
- **Validações**:
  - Senhas devem coincidir
  - Validação de senha forte
- **Ação**: Atualiza senha → TELA-6

## 🎨 Padrão Visual

### 🎵 **Design System**
- **Cores**: Verde Spotify (#1ed760), Preto (#121212)
- **Tipografia**: Segoe UI, San Francisco
- **Layout**: Responsivo, Mobile-first
- **Animações**: Transições suaves (300ms)

### 📱 **Responsividade**
- **Mobile**: < 768px - Layout vertical
- **Tablet**: 768px - 1024px - Layout híbrido
- **Desktop**: > 1024px - Layout completo

## 🛠️ Implementação Técnica

### 📂 **Arquivos JSP Correspondentes**
- **TELA-1**: `web/index.html`
- **TELA-2**: `web/perfil/etapa2.jsp`
- **TELA-3**: `web/perfil/etapa3.jsp`
- **TELA-4**: `web/perfil/etapa3.jsp` (continuação)
- **TELA-5**: `web/perfil/cadastro_sucesso.jsp`
- **TELA-6**: `web/perfil/login.jsp`
- **TELA-7**: `web/perfil/esqueci_senha.jsp`
- **TELA-8**: `web/perfil/reset_senha.jsp` (a implementar)

### 🔄 **Fluxo de Dados**
1. **Frontend**: Validação JavaScript
2. **Backend**: Validação Java
3. **Banco**: Persistência MySQL
4. **Feedback**: Mensagens de sucesso/erro

## 📊 Métricas do Sistema

- **8 telas principais**
- **3 etapas de cadastro**
- **Sistema completo de login**
- **Recuperação de senha**
- **Design responsivo**
- **Validações robustas**
