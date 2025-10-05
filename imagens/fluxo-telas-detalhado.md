# 📱 Fluxo Detalhado das Telas - Spotify Clone

## 🎯 Visão Geral

O sistema Spotify Clone possui **8 telas principais** que formam um fluxo completo e intuitivo para cadastro e gerenciamento de usuários.

## 📊 Mapeamento Completo das Telas

### 🏠 **TELA-1: Dashboard Principal**
- **Arquivo**: `TELA-1.jpg`
- **JSP**: `web/index.html`
- **Descrição**: Página inicial do sistema
- **Elementos Visuais**:
  - Logo do Spotify em verde
  - Botão "Criar Conta" destacado
  - Botão "Fazer Login" secundário
  - Fundo com gradiente verde
  - Design responsivo
- **Funcionalidades**:
  - Redirecionamento para cadastro
  - Redirecionamento para login
  - Interface moderna e atrativa

### 📧 **TELA-2: Etapa 1 - Email e Senha**
- **Arquivo**: `TELA-2.jpg`
- **JSP**: `web/perfil/etapa2.jsp`
- **Descrição**: Primeira etapa do processo de cadastro
- **Campos**:
  - **Email**: Campo obrigatório com validação
  - **Senha**: Campo com validação forte
- **Validações**:
  - Email deve ter formato válido
  - Email deve ser único no sistema
  - Senha mínima de 10 caracteres
  - Senha deve conter 1 letra + 1 número/caractere especial
- **Elementos Visuais**:
  - Indicador "Etapa 1 de 3"
  - Informações sobre requisitos da senha
  - Botão "Avançar" estilizado
- **Ação**: Avança para TELA-3

### 👤 **TELA-3: Etapa 2 - Dados Pessoais**
- **Arquivo**: `TELA-3.jpg`
- **JSP**: `web/perfil/etapa3.jsp`
- **Descrição**: Segunda etapa com informações pessoais
- **Campos**:
  - **Nome**: Nome completo do usuário
  - **Data de Nascimento**: Data com validação de idade
  - **Gênero**: Seleção entre Masculino/Feminino/Outro
- **Validações**:
  - Nome é obrigatório
  - Idade mínima de 15 anos
  - Gênero deve ser selecionado
- **Elementos Visuais**:
  - Indicador "Etapa 2 de 3"
  - Campos organizados verticalmente
  - Botão "Avançar" consistente
- **Ação**: Avança para TELA-4

### ✅ **TELA-4: Etapa 3 - Termos e Finalização**
- **Arquivo**: `TELA-4.jpg`
- **JSP**: `web/perfil/etapa3.jsp` (continuação)
- **Descrição**: Terceira e última etapa do cadastro
- **Elementos**:
  - **Checkbox**: Aceite dos termos de uso
  - **Política de Privacidade**: Link para leitura
  - **Botão**: "Criar Conta" final
- **Validações**:
  - Termos devem ser aceitos obrigatoriamente
  - Todos os campos anteriores validados
- **Elementos Visuais**:
  - Indicador "Etapa 3 de 3"
  - Checkbox destacado
  - Botão final estilizado
- **Ação**: Finaliza cadastro → TELA-5

### 🎉 **TELA-5: Cadastro Realizado com Sucesso**
- **Arquivo**: `TELA-5 CADASTRO NO BANCO.jpg`
- **JSP**: `web/perfil/cadastro_sucesso.jsp`
- **Descrição**: Confirmação de cadastro no banco de dados
- **Elementos**:
  - **Mensagem**: "Cadastro realizado com sucesso!"
  - **Confirmação**: Dados salvos no banco
  - **Botão**: "Fazer Login"
- **Funcionalidades**:
  - Confirmação visual do sucesso
  - Redirecionamento para login
  - Feedback positivo para o usuário
- **Ação**: Redireciona para TELA-6

### 🔐 **TELA-6: Sistema de Login**
- **Arquivo**: `TELA-6.jpg`
- **JSP**: `web/perfil/login.jsp`
- **Descrição**: Sistema de autenticação
- **Campos**:
  - **Email**: Email cadastrado
  - **Senha**: Senha do usuário
- **Elementos**:
  - **Botão**: "Entrar"
  - **Link**: "Esqueci minha senha"
  - **Link**: "Criar conta"
- **Validações**:
  - Email deve existir no banco
  - Senha deve corresponder
  - Credenciais válidas
- **Ação**: Login ou recuperação de senha

### 🔑 **TELA-7: Esqueci a Senha**
- **Arquivo**: `TELA-7.jpg`
- **JSP**: `web/perfil/esqueci_senha.jsp`
- **Descrição**: Recuperação de senha
- **Campos**:
  - **Email**: Email para recuperação
- **Elementos**:
  - **Botão**: "Enviar Link de Recuperação"
  - **Link**: "Voltar ao login"
- **Funcionalidades**:
  - Envio de link por email
  - Validação de email existente
  - Feedback de envio
- **Ação**: Envia link → TELA-8

### 🔄 **TELA-8: Reset de Senha**
- **Arquivo**: `TELA-8.jpg`
- **JSP**: `web/perfil/reset_senha.jsp` (a implementar)
- **Descrição**: Nova senha após recuperação
- **Campos**:
  - **Nova Senha**: Nova senha do usuário
  - **Confirmar Senha**: Confirmação da nova senha
- **Validações**:
  - Senhas devem coincidir
  - Validação de senha forte
  - Token de recuperação válido
- **Elementos**:
  - **Botão**: "Atualizar Senha"
  - **Link**: "Voltar ao login"
- **Ação**: Atualiza senha → TELA-6

## 🔄 Fluxo de Navegação Completo

```
┌─────────────────────────────────────────────────────────────────┐
│                        FLUXO PRINCIPAL                          │
└─────────────────────────────────────────────────────────────────┘

TELA-1 (Dashboard)
    │
    ├─ [Criar Conta] ──► TELA-2 (Email/Senha)
    │                        │
    │                        ▼
    │                    TELA-3 (Dados Pessoais)
    │                        │
    │                        ▼
    │                    TELA-4 (Termos)
    │                        │
    │                        ▼
    │                    TELA-5 (Sucesso!)
    │                        │
    │                        ▼
    │                    TELA-6 (Login)
    │
    └─ [Fazer Login] ──► TELA-6 (Login)
                            │
                            ├─ [Login Bem-sucedido] ──► Dashboard Logado
                            │
                            └─ [Esqueci Senha] ──► TELA-7 (Recuperação)
                                                      │
                                                      ▼
                                                  TELA-8 (Reset)
                                                      │
                                                      ▼
                                                  TELA-6 (Login)
```

## 🎨 Padrão Visual Consistente

### 🎵 **Design System**
- **Cores Primárias**:
  - Verde Spotify: `#1ed760`
  - Verde Escuro: `#1db954`
  - Preto: `#121212`
  - Branco: `#ffffff`
  - Cinza: `#b3b3b3`

### 📱 **Responsividade**
- **Mobile** (< 768px): Layout vertical, menu hambúrguer
- **Tablet** (768px - 1024px): Layout híbrido
- **Desktop** (> 1024px): Layout completo

### ✨ **Animações**
- **Transições**: 300ms ease-in-out
- **Hover Effects**: Scale(1.02) nos botões
- **Loading States**: Indicadores elegantes
- **Feedback Visual**: Cores de sucesso/erro

## 🛠️ Implementação Técnica

### 📂 **Estrutura de Arquivos**
```
web/
├── index.html                    # TELA-1
└── perfil/
    ├── etapa2.jsp               # TELA-2
    ├── etapa3.jsp               # TELA-3 e TELA-4
    ├── cadastro_sucesso.jsp     # TELA-5
    ├── login.jsp                # TELA-6
    ├── esqueci_senha.jsp        # TELA-7
    └── reset_senha.jsp          # TELA-8 (a implementar)
```

### 🔄 **Fluxo de Dados**
1. **Frontend**: Validação JavaScript em tempo real
2. **Backend**: Validação Java com regras de negócio
3. **Banco**: Persistência MySQL com constraints
4. **Feedback**: Mensagens de sucesso/erro elegantes

## 📊 Métricas do Sistema

- **8 telas principais**
- **3 etapas de cadastro**
- **Sistema completo de autenticação**
- **Recuperação de senha funcional**
- **Design 100% responsivo**
- **Validações robustas em todas as camadas**
- **UX inspirada no Spotify oficial**
