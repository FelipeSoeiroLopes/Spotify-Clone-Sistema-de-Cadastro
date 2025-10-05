# 🗄️ Modelo do Banco de Dados - Spotify Clone

## 📊 Estrutura do Banco

### 🏗️ Diagrama da Tabela Principal

```
┌─────────────────────────────────────────────────────────────┐
│                    TABELA: cadastros                        │
├─────────────────────────────────────────────────────────────┤
│  Campo              │ Tipo        │ Restrições             │
├─────────────────────────────────────────────────────────────┤
│  id                  │ INT         │ PK, AUTO_INCREMENT     │
│  nome                │ VARCHAR(100)│ NOT NULL               │
│  data_nascimento     │ DATE        │ NOT NULL               │
│  genero              │ VARCHAR(20) │ NOT NULL               │
│  email               │ VARCHAR(100)│ UNIQUE, NOT NULL       │
│  termos              │ BOOLEAN     │ NOT NULL, DEFAULT FALSE│
│  senha               │ VARCHAR(255)│ NOT NULL               │
│  data_cadastro       │ TIMESTAMP   │ DEFAULT CURRENT_TIMESTAMP│
│  ultimo_login        │ TIMESTAMP   │ NULL                   │
│  ativo               │ BOOLEAN     │ DEFAULT TRUE           │
└─────────────────────────────────────────────────────────────┘
```

### 🔍 Índices Criados

| Índice | Campo | Tipo | Descrição |
|--------|-------|------|-----------|
| `PRIMARY` | `id` | PRIMARY KEY | Chave primária automática |
| `idx_cadastros_nome` | `nome` | INDEX | Busca rápida por nome |
| `idx_cadastros_data_cadastro` | `data_cadastro` | INDEX | Ordenação por data |
| `idx_cadastros_ativo` | `ativo` | INDEX | Filtro de usuários ativos |
| `email` | `email` | UNIQUE | Email único (automático) |

## 📋 Campos Detalhados

### 🆔 **ID** (Chave Primária)
- **Tipo**: `INT AUTO_INCREMENT`
- **Descrição**: Identificador único do usuário
- **Restrições**: Chave primária, não nulo, auto incremento

### 📝 **Nome**
- **Tipo**: `VARCHAR(100)`
- **Descrição**: Nome completo do usuário
- **Restrições**: Não nulo, máximo 100 caracteres
- **Exemplo**: "João Silva Santos"

### 📅 **Data de Nascimento**
- **Tipo**: `DATE`
- **Descrição**: Data de nascimento do usuário
- **Restrições**: Não nulo, formato YYYY-MM-DD
- **Validação**: Idade mínima de 15 anos (aplicada no código)

### ⚧ **Gênero**
- **Tipo**: `VARCHAR(20)`
- **Descrição**: Identidade de gênero
- **Restrições**: Não nulo
- **Valores**: "Masculino", "Feminino", "Outro"

### 📧 **Email**
- **Tipo**: `VARCHAR(100)`
- **Descrição**: Endereço de email único
- **Restrições**: Único, não nulo, formato válido
- **Índice**: UNIQUE (busca rápida para login)

### ✅ **Termos**
- **Tipo**: `BOOLEAN`
- **Descrição**: Aceite dos termos de uso
- **Restrições**: Não nulo, padrão FALSE
- **Valores**: TRUE (aceito), FALSE (não aceito)

### 🔐 **Senha**
- **Tipo**: `VARCHAR(255)`
- **Descrição**: Senha criptografada do usuário
- **Restrições**: Não nulo, mínimo 10 caracteres
- **Validação**: 1 letra + 1 número/caractere especial

### 📅 **Data de Cadastro**
- **Tipo**: `TIMESTAMP`
- **Descrição**: Data e hora do cadastro
- **Restrições**: Automático, padrão CURRENT_TIMESTAMP
- **Formato**: YYYY-MM-DD HH:MM:SS

### 🔄 **Último Login**
- **Tipo**: `TIMESTAMP`
- **Descrição**: Data e hora do último acesso
- **Restrições**: Pode ser nulo
- **Uso**: Controle de atividade do usuário

### ✅ **Ativo**
- **Tipo**: `BOOLEAN`
- **Descrição**: Status do usuário no sistema
- **Restrições**: Padrão TRUE
- **Valores**: TRUE (ativo), FALSE (desativado)

## 🔧 Procedures Criadas

### 📝 **AtualizarUltimoLogin**
```sql
CALL AtualizarUltimoLogin('usuario@email.com');
```
- **Função**: Atualiza o timestamp do último login
- **Parâmetro**: Email do usuário
- **Uso**: Chamado após login bem-sucedido

### 🚫 **DesativarUsuario**
```sql
CALL DesativarUsuario('usuario@email.com');
```
- **Função**: Desativa um usuário no sistema
- **Parâmetro**: Email do usuário
- **Uso**: Para suspensão de contas

## 📊 Consultas Úteis

### 👥 **Usuários por Gênero**
```sql
SELECT genero, COUNT(*) as quantidade 
FROM cadastros 
WHERE ativo = TRUE 
GROUP BY genero;
```

### 📈 **Cadastros por Mês**
```sql
SELECT 
    YEAR(data_cadastro) as ano,
    MONTH(data_cadastro) as mes,
    COUNT(*) as usuarios_cadastrados
FROM cadastros 
GROUP BY YEAR(data_cadastro), MONTH(data_cadastro)
ORDER BY ano DESC, mes DESC;
```

### 🔍 **Usuários Inativos**
```sql
SELECT nome, email, data_cadastro 
FROM cadastros 
WHERE ultimo_login IS NULL AND ativo = TRUE;
```

## 🛡️ Segurança e Auditoria

### 📝 **Tabela de Log**
```sql
CREATE TABLE log_cadastros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    acao VARCHAR(50),
    data_acao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    detalhes TEXT
);
```

### 🔔 **Trigger de Auditoria**
- **Evento**: AFTER INSERT
- **Função**: Registra novos cadastros no log
- **Dados**: ID, nome e email do usuário

## 📦 Dados de Teste

### 👤 **Usuários de Exemplo**
| Nome | Email | Gênero | Data Nascimento |
|------|-------|--------|-----------------|
| João Silva | joao@email.com | Masculino | 1990-05-15 |
| Maria Santos | maria@email.com | Feminino | 1995-08-22 |
| Pedro Oliveira | pedro@email.com | Masculino | 1988-12-10 |

## 🚀 Comandos de Backup

### 💾 **Backup Completo**
```bash
mysqldump -u root -p sistema_cadastro > backup_sistema_cadastro.sql
```

### 🔄 **Restauração**
```bash
mysql -u root -p sistema_cadastro < backup_sistema_cadastro.sql
```

## 📈 Estatísticas do Sistema

### 📊 **Informações do Banco**
- **Charset**: utf8mb4
- **Collation**: utf8mb4_unicode_ci
- **Tabelas**: 2 (cadastros + log_cadastros)
- **Índices**: 5 índices otimizados
- **Procedures**: 2 procedures úteis
- **Triggers**: 1 trigger de auditoria

### 🎯 **Performance**
- **Busca por email**: O(1) com índice UNIQUE
- **Busca por nome**: O(log n) com índice
- **Ordenação por data**: O(log n) com índice
- **Filtro por status**: O(log n) com índice
