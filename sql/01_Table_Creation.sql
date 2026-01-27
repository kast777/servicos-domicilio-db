SET FOREIGN_KEY_CHECKS = 0;



--	Criação das tabelas

-- CONCELHO
DROP TABLE IF EXISTS CONCELHO;
CREATE TABLE CONCELHO(
    id_conc INT AUTO_INCREMENT,
    nome_conc VARCHAR(30) UNIQUE NOT NULL,
    PRIMARY KEY(id_conc)
);

-- FREGUESIA
DROP TABLE IF EXISTS FREGUESIA;
CREATE TABLE FREGUESIA(
    id_conc INT NOT NULL,
    id_freg INT NOT NULL,
    nome_freg VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_conc, id_freg),
    FOREIGN KEY (id_conc) REFERENCES CONCELHO(id_conc)
);

-- LOCALIDADE
DROP TABLE IF EXISTS LOCALIDADE;
CREATE TABLE LOCALIDADE(
    id_loc INT AUTO_INCREMENT PRIMARY KEY,
    nome_loc VARCHAR(30) UNIQUE NOT NULL
);

-- CODIGO_POSTAL
DROP TABLE IF EXISTS CODIGO_POSTAL;
CREATE TABLE CODIGO_POSTAL(
    cod_3_digitos CHAR(3),
    cod_4_digitos CHAR(4),
    id_loc INT NOT NULL,
    PRIMARY KEY (cod_3_digitos, cod_4_digitos),
    FOREIGN KEY (id_loc) REFERENCES LOCALIDADE(id_loc)
);

-- ROLES
DROP TABLE IF EXISTS ROLES;
CREATE TABLE ROLES(
    id_role INT AUTO_INCREMENT,
    role VARCHAR(30) UNIQUE NOT NULL,
    PRIMARY KEY (id_role)
);

-- PESSOA
DROP TABLE IF EXISTS PESSOA;
CREATE TABLE PESSOA(
    nif CHAR(9),
    n_cc VARCHAR(20) UNIQUE,
    n_ss VARCHAR(20) UNIQUE,
    n_sns VARCHAR(20) UNIQUE,
    primeiro_nome VARCHAR(30) UNIQUE,
    ultimo_nome VARCHAR(30) UNIQUE,
    email VARCHAR(50),
    n_telefone VARCHAR(15),
    nome_rua VARCHAR(50),
    n_residencia VARCHAR(5),
    andar VARCHAR(10),
    cod_3_digitos CHAR(3),
    cod_4_digitos CHAR(4),
    id_conc INT,
    id_freg INT,
    id_user INT,
    PRIMARY KEY (nif),
    FOREIGN KEY (cod_3_digitos, cod_4_digitos) REFERENCES CODIGO_POSTAL(cod_3_digitos, cod_4_digitos),
    FOREIGN KEY (id_conc, id_freg) REFERENCES FREGUESIA(id_conc, id_freg)
);

-- USER_TABLE e ALTER TABLE PESSOA em transação
START TRANSACTION;
DROP TABLE IF EXISTS USER_TABLE;

CREATE TABLE USER_TABLE(
    id INT AUTO_INCREMENT,
    username VARCHAR(30) UNIQUE NOT NULL,
    password VARCHAR(30) NOT NULL,
    nif CHAR(9),
    PRIMARY KEY(id),
    FOREIGN KEY (nif) REFERENCES PESSOA(nif)
);

ALTER TABLE PESSOA
    ADD FOREIGN KEY (id_user) REFERENCES USER_TABLE(id);

COMMIT;

-- USER_ROLES
DROP TABLE IF EXISTS USER_ROLES;
CREATE TABLE USER_ROLES (
    id INT,
    id_role INT,
    PRIMARY KEY (id, id_role),
    FOREIGN KEY (id) REFERENCES USER_TABLE(id),
    FOREIGN KEY (id_role) REFERENCES ROLES(id_role)
);

-- CLIENTE
DROP TABLE IF EXISTS CLIENTE;
CREATE TABLE CLIENTE(
    nif CHAR(9),
    data_nascimento DATE,
    PRIMARY KEY (nif),
    FOREIGN KEY (nif) REFERENCES PESSOA(nif)
);

-- SEGURADORA
DROP TABLE IF EXISTS SEGURADORA;
CREATE TABLE SEGURADORA(
    nipc CHAR(9),
    sigla VARCHAR(10),
    nome_seg VARCHAR(30),
    PRIMARY KEY(nipc)
);

-- SEGURO
DROP TABLE IF EXISTS SEGURO;
CREATE TABLE SEGURO(
    nif CHAR(9),
    nipc CHAR(9),
    numero_apolice VARCHAR(30) UNIQUE NOT NULL,
    data_validade DATE,
    tipo_seguro VARCHAR(30),
    PRIMARY KEY (nif, nipc),
    FOREIGN KEY (nif) REFERENCES CLIENTE(nif),
    FOREIGN KEY (nipc) REFERENCES SEGURADORA(nipc)
);

-- PRESTADOR
DROP TABLE IF EXISTS PRESTADOR;
CREATE TABLE PRESTADOR (
    nif CHAR(9),
    preco_hora DECIMAL(10,2),
    PRIMARY KEY (nif),
    FOREIGN KEY (nif) REFERENCES PESSOA(nif)
);

-- CERTIFICADO
DROP TABLE IF EXISTS CERTIFICADO;
CREATE TABLE CERTIFICADO (
    id_certificado INT AUTO_INCREMENT PRIMARY KEY,
    nif CHAR(9),
    url_imagem VARCHAR(300) UNIQUE NOT NULL,
    designacao VARCHAR(200),
    FOREIGN KEY (nif) REFERENCES PRESTADOR(nif)
);

-- TIPO_SERVICO
DROP TABLE IF EXISTS TIPO_SERVICO;
CREATE TABLE TIPO_SERVICO (
    id_tipo_servico INT AUTO_INCREMENT,
    categoria VARCHAR(50),
    designacao VARCHAR(200),
    PRIMARY KEY (id_tipo_servico)
);


-- Transação criação de serviço e adição de coluna
-- SERVICO
START TRANSACTION;
DROP TABLE IF EXISTS SERVICO;
CREATE TABLE SERVICO (
    id_servico INT AUTO_INCREMENT,
    data_aquisicao DATE,
    IVA DECIMAL(5,2),
    nif_prestador CHAR(9),
    nif_cliente CHAR(9),
    id_tipo_servico INT,
    PRIMARY KEY (id_servico),
    FOREIGN KEY (nif_prestador) REFERENCES PRESTADOR(nif),
    FOREIGN KEY (nif_cliente) REFERENCES CLIENTE(nif),
    FOREIGN KEY (id_tipo_servico) REFERENCES TIPO_SERVICO(id_tipo_servico)
);

ALTER TABLE SERVICO
ADD COLUMN data_pagamento  DATE
AFTER data_aquisicao;

COMMIT;

-- TAREFAS
DROP TABLE IF EXISTS TAREFAS;
CREATE TABLE TAREFAS (
    id_tarefa INT AUTO_INCREMENT,
    data_inicio DATETIME,
    data_fim DATETIME,
    preco_hora_aplicado DECIMAL(10,2),
    id_servico INT,
    PRIMARY KEY (id_tarefa),
    FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
);

-- FATURA
DROP TABLE IF EXISTS FATURA;
CREATE TABLE FATURA (
    id_fatura INT AUTO_INCREMENT,
    data_emissao DATE,
    PRIMARY KEY (id_fatura)
);



DROP TABLE IF EXISTS LINHA_FATURA;
CREATE TABLE LINHA_FATURA (
    id_fatura INT,
    num_linha INT,
    id_tarefa INT NOT NULL,
    quantidade INT NOT NULL,
    PRIMARY KEY (id_fatura, num_linha),
    FOREIGN KEY (id_fatura) REFERENCES FATURA(id_fatura),
    FOREIGN KEY (id_tarefa) REFERENCES TAREFAS(id_tarefa)
);


SET FOREIGN_KEY_CHECKS = 1;