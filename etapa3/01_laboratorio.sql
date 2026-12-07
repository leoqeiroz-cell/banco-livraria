-- Versão de portfólio: massa fictícia, sem credenciais e sem DROP DATABASE.
/* ETAPA 3 - LERBEM+
   Criacao do banco, tabelas, alimentacao, consultas, updates e deletes.
   Este script segue o modelo ER da etapa 2:
   USUARIO, CLIENTE, LIVRO, VENDA, ITEM_VENDA e MOV_ESTOQUE.
*/

CREATE DATABASE lerbem_etapa3_demo DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lerbem_etapa3_demo;

SET SQL_SAFE_UPDATES = 0;

/* 1. CRIACAO DAS TABELAS */

CREATE TABLE usuario (
    id_usuario INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    login VARCHAR(50) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NULL,
    perfil VARCHAR(20) NOT NULL,
    ativo TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (id_usuario)
);

CREATE TABLE cliente (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_cadastro DATE NOT NULL,
    clube_vantagens TINYINT(1) NOT NULL DEFAULT 0,
    pontos INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_cliente)
);

CREATE TABLE livro (
    id_livro INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    autor VARCHAR(100) NOT NULL,
    editora VARCHAR(80) NOT NULL,
    genero VARCHAR(60) NOT NULL,
    ano_publicacao INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL,
    ativo TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (id_livro)
);

CREATE TABLE venda (
    id_venda INT NOT NULL AUTO_INCREMENT,
    data_hora DATETIME NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    desconto_aplicado DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    id_usuario INT NOT NULL,
    id_cliente INT,
    PRIMARY KEY (id_venda),
    CONSTRAINT fk_venda_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario),
    CONSTRAINT fk_venda_cliente
        FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

CREATE TABLE item_venda (
    id_item_venda INT NOT NULL AUTO_INCREMENT,
    id_venda INT NOT NULL,
    id_livro INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_item_venda),
    CONSTRAINT fk_item_venda_venda
        FOREIGN KEY (id_venda) REFERENCES venda (id_venda),
    CONSTRAINT fk_item_venda_livro
        FOREIGN KEY (id_livro) REFERENCES livro (id_livro)
);

CREATE TABLE mov_estoque (
    id_movimentacao INT NOT NULL AUTO_INCREMENT,
    id_livro INT NOT NULL,
    id_usuario INT NOT NULL,
    tipo VARCHAR(10) NOT NULL,
    quantidade INT NOT NULL,
    data_hora DATETIME NOT NULL,
    observacao VARCHAR(150),
    PRIMARY KEY (id_movimentacao),
    CONSTRAINT fk_mov_estoque_livro
        FOREIGN KEY (id_livro) REFERENCES livro (id_livro),
    CONSTRAINT fk_mov_estoque_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
);

/* 2. INSERCAO DE DADOS - PELO MENOS 5 REGISTROS EM CADA TABELA */

INSERT INTO usuario (nome, login, senha_hash, perfil, ativo) VALUES
('Leo Queiroz', 'leo.admin', NULL, 'GERENTE', 1),
('Ana Vendas', 'ana.venda', NULL, 'VENDEDOR', 1),
('Carlos Silva', 'carlos.s', NULL, 'VENDEDOR', 1),
('Marta Rocha', 'marta.r', NULL, 'VENDEDOR', 1),
('Joao Lima', 'joao.l', NULL, 'VENDEDOR', 1);

INSERT INTO cliente (nome, cpf, telefone, email, data_cadastro, clube_vantagens, pontos) VALUES
('Cliente Um', '111.111.111-11', '(85) 90000-0001', 'cliente1@example.test', '2026-04-01', 1, 120),
('Cliente Dois', '222.222.222-22', '(85) 90000-0002', 'cliente2@example.test', '2026-04-02', 0, 0),
('Cliente Tres', '333.333.333-33', '(85) 90000-0003', 'cliente3@example.test', '2026-04-03', 1, 80),
('Cliente Quatro', '444.444.444-44', '(85) 90000-0004', 'cliente4@example.test', '2026-04-04', 0, 0),
('Cliente Cinco', '555.555.555-55', '(85) 90000-0005', 'cliente5@example.test', '2026-04-05', 1, 50);

INSERT INTO livro (titulo, isbn, autor, editora, genero, ano_publicacao, preco, quantidade_estoque, ativo) VALUES
('Dom Casmurro', 'ISBN001', 'Machado de Assis', 'LerBEM Editora', 'Romance', 1899, 45.90, 10, 1),
('1984', 'ISBN002', 'George Orwell', 'Companhia das Letras', 'Ficcao', 1949, 54.00, 15, 1),
('O Alquimista', 'ISBN003', 'Paulo Coelho', 'Paralela', 'Ficcao', 1988, 39.90, 20, 1),
('Sapiens', 'ISBN004', 'Yuval Noah Harari', 'LPM', 'Historia', 2011, 65.00, 5, 1),
('Metamorfose', 'ISBN005', 'Franz Kafka', 'LerBEM Editora', 'Novela', 1915, 30.00, 12, 1);

INSERT INTO venda (data_hora, valor_total, desconto_aplicado, id_usuario, id_cliente) VALUES
('2026-04-01 09:30:00', 91.80, 0.00, 1, 1),
('2026-04-02 10:15:00', 54.00, 0.00, 2, 2),
('2026-04-03 14:20:00', 60.00, 5.00, 3, 3),
('2026-04-04 16:40:00', 79.80, 0.00, 4, 4),
('2026-04-05 18:05:00', 30.00, 0.00, 5, 5);

INSERT INTO item_venda (id_venda, id_livro, quantidade, valor_unitario, subtotal) VALUES
(1, 1, 2, 45.90, 91.80),
(2, 2, 1, 54.00, 54.00),
(3, 4, 1, 65.00, 65.00),
(4, 3, 2, 39.90, 79.80),
(5, 5, 1, 30.00, 30.00);

INSERT INTO mov_estoque (id_livro, id_usuario, tipo, quantidade, data_hora, observacao) VALUES
(1, 1, 'ENTRADA', 10, '2026-04-01 08:00:00', 'Cadastro inicial'),
(2, 1, 'ENTRADA', 15, '2026-04-01 08:05:00', 'Cadastro inicial'),
(3, 1, 'ENTRADA', 20, '2026-04-01 08:10:00', 'Cadastro inicial'),
(4, 1, 'ENTRADA', 5, '2026-04-01 08:15:00', 'Cadastro inicial'),
(5, 5, 'SAIDA', 1, '2026-04-05 18:05:00', 'Venda realizada');

/* 3. EXIBICAO DOS DADOS - SELECT EM TODAS AS TABELAS */

SELECT * FROM usuario;
SELECT * FROM cliente;
SELECT * FROM livro;
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM mov_estoque;

/* 4. CONSULTAS ESPECIFICAS COM WHERE */

SELECT * FROM livro
WHERE preco > 40.00;

SELECT * FROM cliente
WHERE clube_vantagens = 1;

SELECT * FROM venda
WHERE valor_total >= 60.00;

SELECT
    v.id_venda,
    v.data_hora,
    u.nome AS vendedor,
    c.nome AS cliente,
    l.titulo AS livro,
    iv.quantidade,
    iv.subtotal
FROM venda AS v
INNER JOIN usuario AS u
    ON u.id_usuario = v.id_usuario
LEFT JOIN cliente AS c
    ON c.id_cliente = v.id_cliente
INNER JOIN item_venda AS iv
    ON iv.id_venda = v.id_venda
INNER JOIN livro AS l
    ON l.id_livro = iv.id_livro
WHERE v.valor_total >= 60.00;

/* 5. EDICAO DOS DADOS - UPDATE EM CADA TABELA */

UPDATE usuario
SET nome = 'Leo Queiroz (Admin)'
WHERE id_usuario = 1;

UPDATE cliente
SET email = 'clienteum.atualizado@example.test',
    pontos = 150
WHERE id_cliente = 1;

UPDATE livro
SET preco = 48.00
WHERE id_livro = 1;

UPDATE venda
SET desconto_aplicado = 10.00
WHERE id_venda = 1;

UPDATE item_venda
SET quantidade = 3,
    subtotal = 137.70
WHERE id_item_venda = 1;

UPDATE mov_estoque
SET observacao = 'Movimentacao conferida'
WHERE id_movimentacao = 1;

/* Recalcula o total líquido após modificar itens e desconto.
   Preço atual do livro não altera o valor unitário histórico da venda. */
UPDATE venda AS v
SET valor_total = (SELECT COALESCE(SUM(iv.subtotal),0) FROM item_venda AS iv WHERE iv.id_venda=v.id_venda) - v.desconto_aplicado;

/* Conferencia dos registros atualizados */
SELECT * FROM usuario WHERE id_usuario = 1;
SELECT * FROM cliente WHERE id_cliente = 1;
SELECT * FROM livro WHERE id_livro = 1;
SELECT * FROM venda WHERE id_venda = 1;
SELECT * FROM item_venda WHERE id_item_venda = 1;
SELECT * FROM mov_estoque WHERE id_movimentacao = 1;

/* 6. EXCLUSAO DOS DADOS - DELETE EM CADA TABELA */
/* Ordem inversa dos relacionamentos para respeitar as chaves estrangeiras. */

DELETE FROM mov_estoque
WHERE id_movimentacao = 5;

DELETE FROM item_venda
WHERE id_item_venda = 5;

DELETE FROM venda
WHERE id_venda = 5;

DELETE FROM livro
WHERE id_livro = 5;

DELETE FROM cliente
WHERE id_cliente = 5;

DELETE FROM usuario
WHERE id_usuario = 5;

/* Conferencia final */
SELECT * FROM usuario;
SELECT * FROM cliente;
SELECT * FROM livro;
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM mov_estoque;

SET SQL_SAFE_UPDATES = 1;
