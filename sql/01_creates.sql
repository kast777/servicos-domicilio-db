-- Tabelas


CREATE TABLE CONCELHO(
	id_conc INT AUTO_INCREMENT,
	nome_conc VARCHAR(30) UNIQUE NOT NULL,
	PRIMARY KEY(id_conc)
	);

CREATE TABLE FREGUESIA(
	id_conc INT NOT NULL,
	id_freg INT NOT NULL,
	nome_freg VARCHAR(30) NOT NULL,
	PRIMARY KEY (id_conc, id_freg),
	FOREIGN KEY (id_conc) REFERENCES CONCELHO(id_conc)
	);

CREATE TABLE LOCALIDADE(
	id_loc INT AUTO_INCREMENT,
	nome_loc VARCHAR(30) UNIQUE NOT NULL,
	PRIMARY KEY(id_loc)
	);

CREATE TABLE CODIGO_POSTAL(
	cod_3_digitos CHAR(3),
	cod_4_digitos CHAR(4),
	id_loc INT NOT NULL,
	PRIMARY KEY (cod_3_digitos, cod_4_digitos),
	FOREIGN KEY (id_loc) REFERENCES LOCALIDADE(id_loc)
	);

CREATE TABLE ROLES(
	id_role INT PRIMARY KEY,
	role VARCHAR(30) UNIQUE NOT NULL
	);


CREATE TABLE PESSOA(
	nif CHAR(9),
	n_cc VARCHAR(20) UNIQUE,
	n_ss VARCHAR(20) UNIQUE,
	n_sns VARCHAR(20) UNIQUE,
	primeiro_nome VARCHAR(30) UNIQUE,
	ultimo_nome VARCHAR(30) UNIQUE,
	email VARCHAR(50),
	n_telefone VARCHAR(15),-- numeros portugueses sao compostos por +351 e 9 caracteres ou seja 12 caracterees total, por segurança escolhemos 15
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

CREATE TABLE USER_TABLE(
	id INT AUTO_INCREMENT,
	username VARCHAR(30) UNIQUE NOT NULL,
	password VARCHAR(30) NOT NULL,
	nif CHAR(9),
	PRIMARY KEY(id),
	FOREIGN KEY (nif) REFERENCES PESSOA(nif)
	);

ALTER TABLE PESSOA	-- dado que iniciamos primeiro pessoa adicionámos este command para certificar que a ligação entre pessoa e user_Table se mantinha
	ADD FOREIGN KEY (id_user) REFERENCES USER_TABLE(id);

CREATE TABLE USER_ROLES (
    id INT,
    id_role INT,
    PRIMARY KEY (id, id_role),
    FOREIGN KEY (id) REFERENCES USER_TABLE(id),
    FOREIGN KEY (id_role) REFERENCES ROLES(id_role)
	);

CREATE TABLE CLIENTE(
	nif CHAR(9),
	data_nascimento DATE,
	PRIMARY KEY (nif),
	FOREIGN KEY (nif) REFERENCES PESSOA(nif)
	);

CREATE TABLE SEGURADORA(
	nipc CHAR(9),
	sigla VARCHAR(10),
	nome_seg VARCHAR(30),
	PRIMARY KEY(nipc)
)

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

CREATE TABLE PRESTADOR (
    nif CHAR(9),
    preco_hora DECIMAL(10,2),
    PRIMARY KEY (nif),
    FOREIGN KEY (nif) REFERENCES PESSOA(nif)
	);

CREATE TABLE CERTIFICADO (
    nif CHAR(9),
    id_certificado INT,
    url_imagem VARCHAR(300) UNIQUE NOT NULL,
    designacao VARCHAR(200),
    PRIMARY KEY (nif, id_certificado),
    FOREIGN KEY (nif) REFERENCES PRESTADOR(nif)
	);

CREATE TABLE TIPO_SERVICO (
    id_tipo_servico INT,
    categoria VARCHAR(50),
    designacao VARCHAR(200)
    PRIMARY KEY (id_tipo_servico)
	);

CREATE TABLE SERVICO (
    id_servico INT,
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

CREATE TABLE TAREFAS (
    id_tarefa INT,
    data_inicio DATETIME,
    data_fim DATETIME,
    preco_hora_aplicado DECIMAL(10,2),
    designacao varchar(100),
    id_servico INT,
    PRIMARY KEY id_tarefa,
    FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
	);


-- Tabela FATURA (Entidade Forte, Ligada 1:1 ao SERVICO)
-- O campo id_servico é UNIQUE para garantir que cada serviço só é faturado uma vez.
CREATE TABLE FATURA (
    id_fatura INT PRIMARY KEY AUTO_INCREMENT,
    id_servico INT NOT NULL UNIQUE, 
    data_emissao DATE NOT NULL,
    valor_total_bruto DECIMAL(10, 2) NOT NULL,
    nif_cliente_fatura VARCHAR(15) NULL, -- NIF do Cliente, OPCIONAL
    
    FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
);


CREATE TABLE LINHA_FATURA (
   id_fatura INT NOT NULL,
   id_linha_fatura INT NOT NULL, -- Removido AUTO_INCREMENT
   id_tarefa INT NOT NULL UNIQUE, 
   
   valor_total_liquido DECIMAL(10, 2) NOT NULL,
   descricao_fatura VARCHAR(255),
   
   PRIMARY KEY (id_fatura, id_linha_fatura), 
   FOREIGN KEY (id_fatura) REFERENCES FATURA(id_fatura),
   FOREIGN KEY (id_tarefa) REFERENCES TAREFAS(id_tarefa)
);

-- Tabela auxiliar para importar os csv

CREATE TABLE CODIGO_POSTAL_AUX (
    localidade_nome VARCHAR(50), 
    cod_4 CHAR(4),               
    cod_3 CHAR(3)                
);

CREATE TABLE CONC_FREG_AUX (
    nome_conc VARCHAR(50), 
    nome_freg VARCHAR(50)          
);

