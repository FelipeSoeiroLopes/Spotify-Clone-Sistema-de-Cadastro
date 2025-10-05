-- =============================================
-- BANCO DE DADOS: sistema_cadastro
-- AUTOR: Felipe Soeiro Lopes
-- DATA: 19/09/2025
-- DESCRIÇÃO: Banco de dados para o Spotify Clone - Sistema de Cadastro
-- =============================================

-- Criar o banco de dados
CREATE DATABASE IF NOT EXISTS sistema_cadastro 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE sistema_cadastro;

-- =============================================
-- TABELA: cadastros (Usuários do Spotify)
-- =============================================
CREATE TABLE IF NOT EXISTS cadastros (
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

-- =============================================
-- ÍNDICES PARA PERFORMANCE
-- =============================================

-- Índice único para email (já criado automaticamente pelo UNIQUE)
-- Índice para busca por nome
CREATE INDEX idx_cadastros_nome ON cadastros(nome);

-- Índice para busca por data de cadastro
CREATE INDEX idx_cadastros_data_cadastro ON cadastros(data_cadastro);

-- Índice para usuários ativos
CREATE INDEX idx_cadastros_ativo ON cadastros(ativo);

-- =============================================
-- DADOS DE TESTE (APENAS 3 USUÁRIOS)
-- =============================================

-- Inserir 3 usuários de teste
INSERT IGNORE INTO cadastros (nome, data_nascimento, genero, email, termos, senha) VALUES
('João Silva', '1990-05-15', 'Masculino', 'joao@email.com', TRUE, 'Senha123@'),
('Maria Santos', '1995-08-22', 'Feminino', 'maria@email.com', TRUE, 'Maria123#'),
('Pedro Oliveira', '1988-12-10', 'Masculino', 'pedro@email.com', TRUE, 'Pedro456!');

-- =============================================
-- CONSULTAS DE VERIFICAÇÃO
-- =============================================

-- Verificar todos os usuários
SELECT * FROM cadastros;

-- Verificar estrutura da tabela
DESCRIBE cadastros;

-- Contar usuários cadastrados
SELECT COUNT(*) as total_usuarios FROM cadastros;

-- Buscar usuário por email (para login)
SELECT * FROM cadastros WHERE email = 'joao@email.com' AND ativo = TRUE;

-- Listar usuários cadastrados hoje
SELECT nome, email, data_cadastro FROM cadastros 
WHERE DATE(data_cadastro) = CURDATE();

-- =============================================
-- CONSULTAS ÚTEIS PARA DESENVOLVIMENTO
-- =============================================

-- Verificar usuários por gênero
SELECT genero, COUNT(*) as quantidade 
FROM cadastros 
WHERE ativo = TRUE 
GROUP BY genero;

-- Usuários cadastrados por mês
SELECT 
    YEAR(data_cadastro) as ano,
    MONTH(data_cadastro) as mes,
    COUNT(*) as usuarios_cadastrados
FROM cadastros 
GROUP BY YEAR(data_cadastro), MONTH(data_cadastro)
ORDER BY ano DESC, mes DESC;

-- Usuários que nunca fizeram login
SELECT nome, email, data_cadastro 
FROM cadastros 
WHERE ultimo_login IS NULL AND ativo = TRUE;

-- =============================================
-- PROCEDURES ÚTEIS
-- =============================================

DELIMITER //

-- Procedure para atualizar último login
CREATE PROCEDURE AtualizarUltimoLogin(IN p_email VARCHAR(100))
BEGIN
    UPDATE cadastros 
    SET ultimo_login = CURRENT_TIMESTAMP 
    WHERE email = p_email AND ativo = TRUE;
END //

-- Procedure para desativar usuário
CREATE PROCEDURE DesativarUsuario(IN p_email VARCHAR(100))
BEGIN
    UPDATE cadastros 
    SET ativo = FALSE 
    WHERE email = p_email;
END //

DELIMITER ;

-- =============================================
-- TRIGGERS PARA AUDITORIA
-- =============================================

-- Trigger para log de novos cadastros
CREATE TABLE IF NOT EXISTS log_cadastros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    acao VARCHAR(50),
    data_acao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    detalhes TEXT
);

DELIMITER //

CREATE TRIGGER tr_novo_cadastro
AFTER INSERT ON cadastros
FOR EACH ROW
BEGIN
    INSERT INTO log_cadastros (usuario_id, acao, detalhes)
    VALUES (NEW.id, 'CADASTRO', CONCAT('Novo usuário: ', NEW.nome, ' - ', NEW.email));
END //

DELIMITER ;

-- =============================================
-- BACKUP E RESTAURAÇÃO
-- =============================================

-- Comando para backup (executar no terminal):
-- mysqldump -u root -p sistema_cadastro > backup_sistema_cadastro.sql

-- Comando para restaurar (executar no terminal):
-- mysql -u root -p sistema_cadastro < backup_sistema_cadastro.sql

-- =============================================
-- INFORMAÇÕES DO SISTEMA
-- =============================================

-- Verificar versão do MySQL
SELECT VERSION() as versao_mysql;

-- Verificar charset do banco
SELECT DEFAULT_CHARACTER_SET_NAME, DEFAULT_COLLATION_NAME 
FROM information_schema.SCHEMATA 
WHERE SCHEMA_NAME = 'sistema_cadastro';

-- Verificar tamanho do banco
SELECT 
    table_schema as 'Banco de Dados',
    ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS 'Tamanho (MB)'
FROM information_schema.tables 
WHERE table_schema = 'sistema_cadastro'
GROUP BY table_schema;
