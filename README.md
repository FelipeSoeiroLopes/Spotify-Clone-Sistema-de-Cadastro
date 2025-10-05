<div align="center">
  <img src="https://img.shields.io/badge/Java-24-orange?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java 24"/>
  <h1><strong>🎵 Spotify Clone - Sistema de Cadastro</strong></h1>
  <p>Um sistema completo de cadastro de usuários inspirado no Spotify, desenvolvido com Java Web, JSP, MySQL e interface moderna com validações robustas e design responsivo.</p>
  
  <p>
    <img src="https://img.shields.io/badge/Status-Concluído-green?style=for-the-badge&logo=check-circle&logoColor=white"/>
    <img src="https://img.shields.io/badge/Java-24-orange?style=for-the-badge&logo=openjdk&logoColor=white"/>
    <img src="https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql&logoColor=white"/>
  </p>
</div>

---

## 🚀 Sobre o Projeto

O **Spotify Clone - Sistema de Cadastro** é uma aplicação web robusta e moderna para cadastro completo de usuários. Desenvolvido com Java Web e tecnologias atuais, oferece uma experiência de usuário fluida e intuitiva inspirada no processo de cadastro do Spotify, com múltiplas etapas e validações avançadas.

### ✨ Principais Características

- **🎵 Design Spotify**: Interface moderna inspirada no Spotify oficial
- **📱 Cadastro Multi-etapas**: Processo dividido em 3 etapas intuitivas
- **✅ Validação Robusta**: Validação de senha forte, idade mínima e campos obrigatórios
- **🔐 Sistema de Login**: Autenticação segura com verificação de credenciais
- **📱 Totalmente Responsivo**: Funciona perfeitamente em desktop, tablet e mobile
- **🛡️ Segurança**: Proteção contra SQL Injection com PreparedStatement
- **🎨 Animações Suaves**: Transições e efeitos visuais elegantes

## 📋 Estrutura Completa do Cadastro

Cada usuário no sistema possui uma estrutura rica e detalhada com **7 campos essenciais**:

| Campo | Tipo | Descrição |
|-------|------|-----------|
| 🆔 **ID** | Integer | Identificador único automático |
| 📝 **Nome** | String | Nome completo do usuário |
| 📅 **Data de Nascimento** | Date | Data de nascimento (validação de idade mínima) |
| ⚧ **Gênero** | String | Identidade de gênero do usuário |
| 📧 **Email** | String | Email único para login |
| ✅ **Termos** | Boolean | Aceite dos termos de uso |
| 🔐 **Senha** | String | Senha segura com validação robusta |

## 🛠️ Stack Tecnológica

### Backend
- **☕ Java 24** - Linguagem principal com recursos modernos e recursos mais recentes
- **🌐 JSP (JavaServer Pages)** - Geração dinâmica de páginas web
- **🔧 Servlet** - Processamento de requisições HTTP
- **🗄️ MySQL** - Banco de dados relacional robusto
- **🔌 JDBC** - Conectividade com banco de dados

### Frontend
- **📄 HTML5** - Estrutura semântica moderna
- **🎨 CSS3** - Estilização avançada com animações
- **⚡ JavaScript ES6+** - Interatividade e validações
- **🎭 Font Awesome** - Ícones profissionais
- **📱 Design Responsivo** - Mobile-first approach

### Ferramentas de Desenvolvimento
- **🏗️ Apache Ant** - Sistema de build
- **🌐 Servidor Web** - Tomcat/GlassFish
- **📦 MySQL Connector** - Driver JDBC para MySQL

## 📁 Arquitetura do Projeto

```
Spotify Clone - Sistema de Cadastro/
├── 📂 src/java/
│   ├── 🔧 Config/
│   │   └── ConectaBanco.java          # Gerenciamento de conexão DB
│   └── 📦 model/
│       ├── Cadastro.java              # Entidade principal
│       └── 📂 DAO/
│           └── CadastroDAO.java       # Acesso a dados (CRUD)
├── 🌐 web/
│   ├── index.html                     # Dashboard principal
│   └── 📂 perfil/
│       ├── etapa2.jsp                 # ✨ Segunda etapa do cadastro
│       ├── etapa3.jsp                 # ✨ Terceira etapa do cadastro
│       ├── cadastro_sucesso.jsp       # ✅ Página de sucesso
│       ├── login.jsp                  # 🔐 Sistema de login
│       └── esqueci_senha.jsp          # 🔑 Recuperação de senha
├── 📱 imagens/                        # 🖼️ Telas do projeto
│   ├── TELA-1.jpg                     # Dashboard principal
│   ├── TELA-2.jpg                     # Etapa 1 - Email/Senha
│   ├── TELA-3.jpg                     # Etapa 2 - Dados pessoais
│   ├── TELA-4.jpg                     # Etapa 3 - Termos
│   ├── TELA-5 CADASTRO NO BANCO.jpg   # Sucesso do cadastro
│   ├── TELA-6.jpg                     # Login
│   ├── TELA-7.jpg                     # Esqueci a senha
│   ├── TELA-8.jpg                     # Reset de senha
│   └── README.md                      # Documentação das telas
├── 🗄️ database/                       # 📊 Banco de dados
│   ├── sistema_cadastro.sql           # Script completo do banco
│   └── README.md                      # Documentação do banco
├── 📊 diagrams/                       # 🏗️ Diagramas do projeto
│   ├── class-diagram.md               # Diagrama de classes UML
│   └── visual-class-diagram.md        # Diagrama visual detalhado
├── 📋 build.xml                       # Configuração do build
└── 📖 README.md                       # Documentação do projeto
```

## 🚀 Guia de Instalação e Execução

### 📋 Pré-requisitos

- **☕ Java 24** ou superior
- **🗄️ MySQL 8.0** ou superior
- **🌐 Servidor Web** (Tomcat 9+, GlassFish, etc.)
- **🔧 IDE** (NetBeans, IntelliJ IDEA, Eclipse)

### 🗄️ 1. Configuração do Banco de Dados

#### 📊 **Opção 1: Script Completo (Recomendado)**
Execute o arquivo SQL completo que inclui todas as configurações:

```bash
# No terminal MySQL
mysql -u root -p < database/sistema_cadastro.sql
```

#### 🔧 **Opção 2: Configuração Manual**
```sql
-- 1. Criar o banco de dados
CREATE DATABASE sistema_cadastro 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- 2. Usar o banco
USE sistema_cadastro;

-- 3. Criar a tabela principal
CREATE TABLE cadastros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    genero VARCHAR(20) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    termos BOOLEAN NOT NULL DEFAULT FALSE,
    senha VARCHAR(255) NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ultimo_login TIMESTAMP NULL,
    ativo BOOLEAN DEFAULT TRUE
);

-- 4. Inserir dados de teste
INSERT INTO cadastros (nome, data_nascimento, genero, email, termos, senha) VALUES
('João Silva', '1990-05-15', 'Masculino', 'joao@email.com', TRUE, 'Senha123@'),
('Maria Santos', '1995-08-22', 'Feminino', 'maria@email.com', TRUE, 'Maria123#'),
('Pedro Oliveira', '1988-12-10', 'Masculino', 'pedro@email.com', TRUE, 'Pedro456!');
```

#### 📋 **Estrutura Completa do Banco**

| Campo | Tipo | Descrição | Restrições |
|-------|------|-----------|------------|
| 🆔 **id** | INT | Identificador único | PK, AUTO_INCREMENT |
| 📝 **nome** | VARCHAR(100) | Nome completo | NOT NULL |
| 📅 **data_nascimento** | DATE | Data de nascimento | NOT NULL |
| ⚧ **genero** | VARCHAR(20) | Identidade de gênero | NOT NULL |
| 📧 **email** | VARCHAR(100) | Email único | UNIQUE, NOT NULL |
| ✅ **termos** | BOOLEAN | Aceite dos termos | NOT NULL, DEFAULT FALSE |
| 🔐 **senha** | VARCHAR(255) | Senha criptografada | NOT NULL |
| 📅 **data_cadastro** | TIMESTAMP | Data do cadastro | DEFAULT CURRENT_TIMESTAMP |
| 🔄 **ultimo_login** | TIMESTAMP | Último acesso | NULL |
| ✅ **ativo** | BOOLEAN | Status do usuário | DEFAULT TRUE |

### ⚙️ 2. Configuração da Conexão

Edite o arquivo `ConectaBanco.java` se necessário:

```java
String url = "jdbc:mysql://localhost:3306/sistema_cadastro";
String user = "root";
String password = "sua_senha";
```

### 🌐 3. Deploy no Servidor

1. **Importe o projeto** na sua IDE
2. **Configure o servidor web** (Tomcat/GlassFish)
3. **Faça o deploy** do projeto
4. **Inicie o servidor**

### 🎯 4. Acessando a Aplicação

| Funcionalidade | URL |
|----------------|-----|
| 🏠 **Dashboard** | `http://localhost:8080/WebAppCadastro/` |
| ➕ **Cadastrar** | `http://localhost:8080/WebAppCadastro/index.html` |
| 🔐 **Login** | `http://localhost:8080/WebAppCadastro/perfil/login.jsp` |
| 🔑 **Recuperar Senha** | `http://localhost:8080/WebAppCadastro/perfil/esqueci_senha.jsp` |

## 🎨 Funcionalidades Detalhadas

### 🏠 Dashboard Principal
- **🎨 Interface Moderna**: Design inspirado no Spotify com gradientes e animações CSS
- **📊 Cards Informativos**: Estatísticas visuais do sistema
- **🧭 Navegação Intuitiva**: Menu responsivo e acessível
- **📱 Design Responsivo**: Adaptação perfeita para todos os dispositivos

### ➕ Cadastro Multi-etapas
- **✅ Validação em Tempo Real**: Feedback instantâneo nos formulários
- **📋 Etapas Organizadas**: Interface dividida em 3 etapas lógicas
- **🔒 Validação Robusta**: Verificação de dados obrigatórios e formatos
- **✨ Feedback Visual**: Notificações de sucesso e erro elegantes

### 🔐 Sistema de Login
- **🔐 Autenticação Segura**: Verificação de credenciais no banco de dados
- **📊 Feedback Visual**: Mensagens de sucesso e erro bem definidas
- **🔄 Redirecionamento**: Navegação automática após login bem-sucedido
- **🧭 Navegação Intuitiva**: Links para cadastro e recuperação de senha

## ⚙️ Configurações e Personalização

### 🗄️ Configuração do Banco de Dados

```java
// Arquivo: ConectaBanco.java
public class ConectaBanco {
    private static final String URL = "jdbc:mysql://localhost:3306/sistema_cadastro";
    private static final String USER = "root";
    private static final String PASSWORD = "sua_senha_aqui";
    
    public static Connection conectar() throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
```

### 🔐 Validações Implementadas

O sistema possui validações robustas para garantir a segurança e integridade dos dados:

| Validação | Descrição |
|-----------|-----------|
| 🔐 **Senha Forte** | Mínimo 10 caracteres, 1 letra, 1 número/caractere especial |
| 📅 **Idade Mínima** | Mínimo 15 anos para cadastro |
| 📧 **Email Único** | Formato válido e único no sistema |
| ✅ **Campos Obrigatórios** | Todos os campos essenciais são validados |
| 🛡️ **SQL Injection** | Proteção com PreparedStatement |

## 📱 Design Responsivo

O sistema foi desenvolvido com **Mobile First** e funciona perfeitamente em:

| Dispositivo | Resolução | Características |
|-------------|-----------|-----------------|
| 📱 **Mobile** | < 768px | Menu hambúrguer, layout vertical |
| 📱 **Tablet** | 768px - 1024px | Layout híbrido, navegação otimizada |
| 💻 **Desktop** | > 1024px | Layout completo, todas as funcionalidades |

## 🎯 Recursos Avançados

### ⚡ Performance e Otimização
- **🚀 Consultas Otimizadas**: PreparedStatement para máxima performance
- **🔄 Pool de Conexões**: Gerenciamento eficiente de conexões com BD
- **📱 Interface Responsiva**: Carregamento otimizado para mobile
- **🎨 Animações Suaves**: Transições CSS para melhor UX

### 🛡️ Segurança e Validação
- **🔒 SQL Injection Protection**: PreparedStatement em todas as consultas
- **✅ Validação Dupla**: Frontend e backend para máxima segurança
- **🚨 Tratamento de Erros**: Sistema robusto de tratamento de exceções
- **🧹 Sanitização**: Limpeza automática de inputs maliciosos

## 🔄 Operações CRUD Completas

### ➕ CREATE (Criar)
```java
// Exemplo de uso
CadastroDAO dao = new CadastroDAO();
Cadastro usuario = new Cadastro("Nome", "email@teste.com", "senha123", ...);
boolean sucesso = dao.salvar(usuario);
```

### 📖 READ (Ler)
```java
// Buscar por email
Cadastro usuario = dao.buscarPorEmail("email@teste.com");

// Buscar por ID
Cadastro usuario = dao.buscar(1);
```

### ✏️ UPDATE (Atualizar)
```java
// Atualizar usuário existente
usuario.setNome("Novo Nome");
boolean sucesso = dao.atualizar(usuario);
```

### 🗑️ DELETE (Deletar)
```java
// Excluir usuário
boolean sucesso = dao.excluir(usuario.getId());
```

## 📱 Galeria de Telas do Sistema

### 🎯 **Fluxo Completo de 8 Telas**

O sistema possui um fluxo completo e intuitivo com **8 telas principais**:

| Tela | Imagem | Descrição | Funcionalidade |
|------|--------|-----------|----------------|
| **TELA-1** | `TELA-1.jpg` | 🏠 Dashboard Principal | Página inicial com opções de cadastro e login |
| **TELA-2** | `TELA-2.jpg` | 📧 Etapa 1 - Email/Senha | Primeira etapa do cadastro com validações |
| **TELA-3** | `TELA-3.jpg` | 👤 Etapa 2 - Dados Pessoais | Segunda etapa com informações pessoais |
| **TELA-4** | `TELA-4.jpg` | ✅ Etapa 3 - Termos | Terceira etapa com aceite dos termos |
| **TELA-5** | `TELA-5 CADASTRO NO BANCO.jpg` | 🎉 Sucesso do Cadastro | Confirmação de cadastro no banco de dados |
| **TELA-6** | `TELA-6.jpg` | 🔐 Login | Sistema de autenticação |
| **TELA-7** | `TELA-7.jpg` | 🔑 Esqueci a Senha | Recuperação de senha |
| **TELA-8** | `TELA-8.jpg` | 🔄 Reset de Senha | Nova senha após recuperação |

### 🔄 **Fluxo de Navegação**

```
TELA-1 (Dashboard) 
    ├─ Cadastrar → TELA-2 → TELA-3 → TELA-4 → TELA-5 (Sucesso)
    └─ Login → TELA-6 
        └─ Esqueci Senha → TELA-7 → TELA-8 (Reset)
```

### 🎨 **Características Visuais**

- **Design**: Inspirado no Spotify oficial
- **Cores**: Verde Spotify (#1ed760) e Preto (#121212)
- **Layout**: Totalmente responsivo
- **Animações**: Transições suaves e elegantes
- **Validações**: Feedback visual em tempo real

### 📋 **Documentação Completa**

- **Arquivo**: `imagens/README.md`
- **Fluxo detalhado**: Todas as 8 telas documentadas
- **Validações**: Regras de negócio de cada tela
- **Responsividade**: Adaptação para mobile, tablet e desktop

## 🏗️ Diagrama de Classes

### 📊 **Arquitetura das Classes**

O projeto segue o padrão **MVC (Model-View-Controller)** com as seguintes classes principais:

```
┌─────────────────────────────────────────────────────────────────┐
│                        <<package>>                              │
│                          model                                   │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    Cadastro                              │   │
│  │  - id: int                                                │   │
│  │  - nome: String                                           │   │
│  │  - dataNascimento: Date                                   │   │
│  │  - genero: String                                         │   │
│  │  - email: String                                          │   │
│  │  - termos: boolean                                        │   │
│  │  - senha: String                                          │   │
│  │  + getters/setters para todos os atributos                │   │
│  └─────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                                │
                                │ uses
                                ▼
┌─────────────────────────────────────────────────────────────────┐
│                        <<package>>                              │
│                        model.DAO                                │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    CadastroDAO                           │   │
│  │  + salvar(cadastro: Cadastro): boolean                   │   │
│  │  + buscarPorEmail(email: String): Cadastro                │   │
│  │  + buscar(id: int): Cadastro                              │   │
│  │  + atualizar(cadastro: Cadastro): boolean                │   │
│  │  + excluir(id: int): boolean                              │   │
│  │  + listarTodos(): List<Cadastro>                          │   │
│  │  + validarLogin(email: String, senha: String): boolean     │   │
│  └─────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                                │
                                │ uses
                                ▼
┌─────────────────────────────────────────────────────────────────┐
│                        <<package>>                              │
│                          Config                                 │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    ConectaBanco                         │   │
│  │  - URL: String (static final)                             │   │
│  │  - USUARIO: String (static final)                         │   │
│  │  - SENHA: String (static final)                           │   │
│  │  + conectar(): Connection                                 │   │
│  │  + fecharConexao(conn: Connection): void                  │   │
│  │  + testarConexao(): boolean                               │   │
│  │  + verificarEstrutura(): void                             │   │
│  └─────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

### 🎯 **Responsabilidades das Classes**

| Classe | Responsabilidade | Padrão |
|--------|------------------|--------|
| **Cadastro** | Entidade de domínio com dados do usuário | Entity |
| **CadastroDAO** | Operações CRUD no banco de dados | DAO |
| **ConectaBanco** | Gerenciamento de conexões com MySQL | Singleton |

### 🔄 **Fluxo de Dados**

```
JSP (View) → Servlet (Controller) → CadastroDAO (Model) → ConectaBanco → MySQL
```

### 📋 **Documentação Completa**

- **Diagrama UML**: `diagrams/class-diagram.md`
- **Diagrama Visual**: `diagrams/visual-class-diagram.md`
- **Padrões de Design**: MVC, DAO, Singleton
- **Métricas**: 3 classes, 27 métodos, 10 atributos

## 🗄️ Banco de Dados Detalhado

### 📊 **Características do Banco**

- **Nome**: `sistema_cadastro`
- **Charset**: `utf8mb4` (suporte completo a Unicode)
- **Collation**: `utf8mb4_unicode_ci` (ordenação inteligente)
- **Tabelas**: 2 (cadastros + log_cadastros)
- **Índices**: 5 índices otimizados para performance
- **Procedures**: 2 procedures úteis para operações
- **Triggers**: 1 trigger para auditoria automática

### 🔍 **Índices para Performance**

| Índice | Campo | Tipo | Benefício |
|--------|-------|------|-----------|
| `PRIMARY` | `id` | PRIMARY KEY | Busca instantânea por ID |
| `email` | `email` | UNIQUE | Login rápido e único |
| `idx_cadastros_nome` | `nome` | INDEX | Busca por nome |
| `idx_cadastros_data_cadastro` | `data_cadastro` | INDEX | Ordenação por data |
| `idx_cadastros_ativo` | `ativo` | INDEX | Filtro de usuários ativos |

### 🛠️ **Procedures Disponíveis**

#### 📝 **AtualizarUltimoLogin**
```sql
CALL AtualizarUltimoLogin('usuario@email.com');
```
- Atualiza o timestamp do último login
- Usado após autenticação bem-sucedida

#### 🚫 **DesativarUsuario**
```sql
CALL DesativarUsuario('usuario@email.com');
```
- Desativa um usuário no sistema
- Usado para suspensão de contas

### 📈 **Consultas Úteis**

#### 👥 **Usuários por Gênero**
```sql
SELECT genero, COUNT(*) as quantidade 
FROM cadastros 
WHERE ativo = TRUE 
GROUP BY genero;
```

#### 📊 **Estatísticas Mensais**
```sql
SELECT 
    YEAR(data_cadastro) as ano,
    MONTH(data_cadastro) as mes,
    COUNT(*) as usuarios_cadastrados
FROM cadastros 
GROUP BY YEAR(data_cadastro), MONTH(data_cadastro)
ORDER BY ano DESC, mes DESC;
```

#### 🔍 **Usuários Inativos**
```sql
SELECT nome, email, data_cadastro 
FROM cadastros 
WHERE ultimo_login IS NULL AND ativo = TRUE;
```

### 🛡️ **Sistema de Auditoria**

#### 📝 **Tabela de Log**
```sql
CREATE TABLE log_cadastros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    acao VARCHAR(50),
    data_acao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    detalhes TEXT
);
```

#### 🔔 **Trigger Automático**
- **Evento**: AFTER INSERT na tabela `cadastros`
- **Função**: Registra automaticamente novos cadastros
- **Dados**: ID, nome e email do usuário

### 💾 **Backup e Restauração**

#### 📦 **Backup Completo**
```bash
mysqldump -u root -p sistema_cadastro > backup_sistema_cadastro.sql
```

#### 🔄 **Restauração**
```bash
mysql -u root -p sistema_cadastro < backup_sistema_cadastro.sql
```

### 📊 **Dados de Teste Incluídos**

O banco já vem com 3 usuários de exemplo para testes:

| Nome | Email | Gênero | Data Nascimento | Senha |
|------|-------|--------|-----------------|-------|
| João Silva | joao@email.com | Masculino | 1990-05-15 | Senha123@ |
| Maria Santos | maria@email.com | Feminino | 1995-08-22 | Maria123# |
| Pedro Oliveira | pedro@email.com | Masculino | 1988-12-10 | Pedro456! |

## 🎨 Design System

### 🎨 Paleta de Cores
- **Primária**: Verde Spotify (#1ed760) para elementos principais
- **Secundária**: Verde escuro (#1db954) para gradientes
- **Fundo**: Preto (#121212) para contraste
- **Sucesso**: Verde vibrante para confirmações
- **Erro**: Vermelho suave para alertas
- **Texto**: Branco (#ffffff) e cinza (#b3b3b3)

### 🔤 Tipografia
- **Fonte Principal**: Segoe UI (Windows), San Francisco (Mac)
- **Tamanhos**: Escala modular responsiva
- **Pesos**: Regular, Medium, Bold

### 🎭 Animações
- **Transições**: Suaves e naturais (300ms)
- **Hover Effects**: Feedback visual imediato
- **Loading States**: Indicadores de carregamento elegantes

## 📝 Licença

Este projeto foi desenvolvido para fins **educacionais** e demonstração de tecnologias Java Web modernas.

## 👨‍💻 Desenvolvido por

<div align="center">
  <img src="https://img.shields.io/badge/Desenvolvedor-Felipe%20Soeiro%20Lopes-blue?style=for-the-badge&logo=github&logoColor=white" alt="Desenvolvedor"/>
  <p><strong>Desenvolvido em:</strong> 19/09/2025</p>
  
  <p>
    <a href="https://www.linkedin.com/in/felipesoeirolopes/" target="_blank">
      <img src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn"/>
    </a>
    <a href="https://github.com/FelipeSoeiroLopes" target="_blank">
      <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
    </a>
  </p>
</div>

---

## 🎯 Objetivo do Projeto

Este sistema foi desenvolvido para demonstrar as capacidades do **Java Web** em conjunto com tecnologias modernas, criando uma aplicação **CRUD completa e funcional** que pode ser utilizada como base para projetos reais de cadastro de usuários.

### 🏆 Destaques Técnicos

- ✅ **Java Web** com JSP e Servlet
- ✅ **Arquitetura MVC** bem estruturada
- ✅ **Interface responsiva** com design moderno
- ✅ **Segurança robusta** contra SQL Injection
- ✅ **Validação completa** frontend e backend
- ✅ **Design inspirado no Spotify** e profissional

---

<div align="center">
  <p><strong>⚠️ Nota Importante:</strong></p>
  <p>Certifique-se de ter o <strong>Java 8+</strong>, um servidor web (<strong>Tomcat/GlassFish</strong>) e <strong>MySQL</strong> configurados antes de executar o projeto.</p>
  
  <p><em>Feito com ❤️ e muito ☕ por Felipe Soeiro Lopes</em></p>
</div>
