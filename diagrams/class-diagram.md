# 🏗️ Diagrama de Classes - Spotify Clone

## 📊 Diagrama UML das Classes

```
┌─────────────────────────────────────────────────────────────────┐
│                        <<package>>                              │
│                          model                                   │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    Cadastro                              │   │
│  ├─────────────────────────────────────────────────────────┤   │
│  │ - id: int                                                │   │
│  │ - nome: String                                           │   │
│  │ - dataNascimento: Date                                   │   │
│  │ - genero: String                                         │   │
│  │ - email: String                                          │   │
│  │ - termos: boolean                                        │   │
│  │ - senha: String                                          │   │
│  ├─────────────────────────────────────────────────────────┤   │
│  │ + Cadastro()                                             │   │
│  │ + getId(): int                                           │   │
│  │ + setId(id: int): void                                   │   │
│  │ + getNome(): String                                      │   │
│  │ + setNome(nome: String): void                            │   │
│  │ + getDataNascimento(): Date                               │   │
│  │ + setDataNascimento(data: Date): void                     │   │
│  │ + getGenero(): String                                    │   │
│  │ + setGenero(genero: String): void                        │   │
│  │ + getEmail(): String                                     │   │
│  │ + setEmail(email: String): void                          │   │
│  │ + isTermos(): boolean                                    │   │
│  │ + setTermos(termos: boolean): void                       │   │
│  │ + getSenha(): String                                     │   │
│  │ + setSenha(senha: String): void                          │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
                                │
                                │ uses
                                ▼
┌─────────────────────────────────────────────────────────────────┐
│                        <<package>>                              │
│                        model.DAO                                │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    CadastroDAO                           │   │
│  ├─────────────────────────────────────────────────────────┤   │
│  │                                                         │   │
│  ├─────────────────────────────────────────────────────────┤   │
│  │ + salvar(cadastro: Cadastro): boolean                   │   │
│  │ + buscarPorEmail(email: String): Cadastro                │   │
│  │ + buscar(id: int): Cadastro                              │   │
│  │ + atualizar(cadastro: Cadastro): boolean                │   │
│  │ + excluir(id: int): boolean                              │   │
│  │ + listarTodos(): List<Cadastro>                          │   │
│  │ + validarLogin(email: String, senha: String): boolean   │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
                                │
                                │ uses
                                ▼
┌─────────────────────────────────────────────────────────────────┐
│                        <<package>>                              │
│                          Config                                 │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    ConectaBanco                         │   │
│  ├─────────────────────────────────────────────────────────┤   │
│  │ - URL: String (static final)                             │   │
│  │ - USUARIO: String (static final)                         │   │
│  │ - SENHA: String (static final)                           │   │
│  ├─────────────────────────────────────────────────────────┤   │
│  │ + conectar(): Connection                                 │   │
│  │ + fecharConexao(conn: Connection): void                  │   │
│  │ + fecharStatement(stmt: PreparedStatement): void          │   │
│  │ + fecharResultSet(rs: ResultSet): void                   │   │
│  │ + testarConexao(): boolean                               │   │
│  │ + verificarEstrutura(): void                             │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

## 🔗 Relacionamentos entre Classes

### 📋 **Cadastro (Entidade)**
- **Responsabilidade**: Representar um usuário do sistema
- **Atributos**: 7 campos principais do cadastro
- **Métodos**: Getters e setters para todos os atributos
- **Relacionamentos**: Usado por CadastroDAO

### 🗄️ **CadastroDAO (Data Access Object)**
- **Responsabilidade**: Gerenciar operações CRUD no banco de dados
- **Métodos Principais**:
  - `salvar()` - Criar novo cadastro
  - `buscarPorEmail()` - Buscar por email (login)
  - `buscar()` - Buscar por ID
  - `atualizar()` - Atualizar cadastro existente
  - `excluir()` - Remover cadastro
- **Relacionamentos**: Usa Cadastro e ConectaBanco

### 🔌 **ConectaBanco (Configuração)**
- **Responsabilidade**: Gerenciar conexões com o banco de dados
- **Métodos Principais**:
  - `conectar()` - Estabelecer conexão
  - `fecharConexao()` - Fechar conexão
  - `testarConexao()` - Testar conectividade
- **Relacionamentos**: Usado por CadastroDAO

## 🎯 Padrões de Design Utilizados

### 📦 **Model-View-Controller (MVC)**
```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│    VIEW     │    │ CONTROLLER  │    │    MODEL    │
│             │    │             │    │             │
│ JSP Pages   │◄──►│ Servlets    │◄──►│ Cadastro    │
│ HTML Forms  │    │ JSP Logic   │    │ CadastroDAO │
│             │    │             │    │ ConectaBanco│
└─────────────┘    └─────────────┘    └─────────────┘
```

### 🗄️ **Data Access Object (DAO)**
- **CadastroDAO** implementa o padrão DAO
- Encapsula toda lógica de acesso a dados
- Fornece interface limpa para operações CRUD

### 🔧 **Singleton (ConectaBanco)**
- Métodos estáticos para conexão
- Configuração centralizada
- Reutilização de conexões

## 📊 Fluxo de Dados

### ➕ **Cadastro de Usuário**
```
1. JSP (View) → 2. Servlet (Controller) → 3. CadastroDAO (Model) → 4. ConectaBanco → 5. MySQL
```

### 🔐 **Login de Usuário**
```
1. JSP (View) → 2. Servlet (Controller) → 3. CadastroDAO.buscarPorEmail() → 4. ConectaBanco → 5. MySQL
```

### 📋 **Listagem de Usuários**
```
1. JSP (View) → 2. Servlet (Controller) → 3. CadastroDAO.listarTodos() → 4. ConectaBanco → 5. MySQL
```

## 🛡️ Segurança e Validação

### 🔒 **Camada de Segurança**
- **PreparedStatement**: Proteção contra SQL Injection
- **Validação de Senha**: Regras de complexidade
- **Validação de Email**: Formato e unicidade
- **Validação de Idade**: Mínimo 15 anos

### ✅ **Validações Implementadas**
- **Frontend**: JavaScript para validação em tempo real
- **Backend**: Validação no servidor antes de salvar
- **Banco**: Constraints e índices únicos

## 🚀 Extensibilidade

### 🔧 **Pontos de Extensão**
1. **Novos Campos**: Adicionar atributos na classe Cadastro
2. **Novas Validações**: Implementar na classe CadastroDAO
3. **Novos Relatórios**: Criar métodos específicos no DAO
4. **Auditoria**: Implementar triggers no banco

### 📈 **Melhorias Futuras**
- Implementar padrão Repository
- Adicionar cache com Redis
- Implementar paginação
- Adicionar logs de auditoria
- Implementar soft delete
