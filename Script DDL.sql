
Equipe: Mateus Miranda, Ruan Gouveia, Lauro Gabriel, Arthur Henrique



--CONECXÃO DO DB


PGHOST='ep-round-dew-ac0np6ym-pooler.sa-east-1.aws.neon.tech'
PGDATABASE='BadPlay'
PGUSER='neondb_owner'
PGPASSWORD='npg_DM4QoW9TOhYX'
PGSSLMODE='require'
PGCHANNELBINDING='require'




--CRIAÇÃO DO BANCO DE DADOS

--CRIAÇÃO DOS TIPOS ENUMERADOS 

CREATE TYPE status_assinatura AS ENUM ('Ativo', 'Cancelado', 'Expirado', 'Pendente');
CREATE TYPE assinatura_tipo AS ENUM ('Basico', 'Padrao', 'Premium');
CREATE TYPE conteudo_tipo AS ENUM ('Filme', 'Serie');


-- CRIAÇÃO DAS TABELAS

-- Tabela: administrador

CREATE TABLE administrador (
    id_administrador SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL
);


-- Tabela: usuario

CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL
);


-- Tabela: genero

CREATE TABLE genero (
    id_genero SERIAL PRIMARY KEY,
    nome VARCHAR(20) NOT NULL
);


-- Tabela: plano (define os tipos de planos disponíveis)

CREATE TABLE plano (
    id_plano SERIAL PRIMARY KEY,
    tipo assinatura_tipo NOT NULL,
    valor NUMERIC(10, 2) NOT NULL,
    CONSTRAINT plano_tipo_valor_key UNIQUE (tipo, valor)
);


-- Tabela: assinatura 

CREATE TABLE assinatura (
    id_assinatura SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES usuario(id_usuario),
    id_plano INT NOT NULL REFERENCES plano(id_plano),
    data_inicio DATE NOT NULL DEFAULT CURRENT_DATE,
    data_fim DATE GENERATED ALWAYS AS (data_inicio + INTERVAL '30 days') STORED,
    status status_assinatura NOT NULL DEFAULT 'Ativo'
);



-- Tabela: conteudo 

CREATE TABLE conteudo (
    id_conteudo SERIAL PRIMARY KEY,
    titulo VARCHAR(50) NOT NULL,
    descricao TEXT,
    tipo conteudo_tipo NOT NULL,
    ano_lancamento INT,
    id_administrador INT REFERENCES administrador(id_administrador)
);



-- Tabela de Ligação: conteudo_genero

CREATE TABLE conteudo_genero (
    id_conteudo INT NOT NULL REFERENCES conteudo(id_conteudo) ON DELETE CASCADE,
    id_genero INT NOT NULL REFERENCES genero(id_genero) ON DELETE CASCADE,
    PRIMARY KEY (id_conteudo, id_genero)
);



-- Tabela: filme (herda de conteudo)

CREATE TABLE filme (
    id_filme INT PRIMARY KEY REFERENCES conteudo(id_conteudo) ON DELETE CASCADE,
    duracao INTERVAL NOT NULL,
    url_filme TEXT
);



-- Tabela: serie (herda de conteudo)

CREATE TABLE serie (
    id_serie INT PRIMARY KEY REFERENCES conteudo(id_conteudo) ON DELETE CASCADE
);



-- Tabela: temporada

CREATE TABLE temporada (
    id_temporada SERIAL PRIMARY KEY,
    id_serie INT NOT NULL REFERENCES serie(id_serie) ON DELETE CASCADE,
    numero_temporada INT NOT NULL
);



-- Tabela: episodio

CREATE TABLE episodio (
    id_episodio SERIAL PRIMARY KEY,
    numero INT NOT NULL,
    duracao INTERVAL NOT NULL,
    id_temporada INT NOT NULL REFERENCES temporada(id_temporada) ON DELETE CASCADE,
    url_episodio TEXT
);



-- Tabela: lista_desejo

CREATE TABLE lista_desejo (
    id_lista SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    data_criacao DATE NOT NULL DEFAULT CURRENT_DATE,
    id_usuario INT NOT NULL REFERENCES usuario(id_usuario)
);


-- Tabela de Ligação: lista_desejo_conteudo


CREATE TABLE lista_desejo_conteudo (
    id_lista INT NOT NULL REFERENCES lista_desejo(id_lista) ON DELETE CASCADE,
    id_conteudo INT NOT NULL REFERENCES conteudo(id_conteudo) ON DELETE CASCADE,
    PRIMARY KEY (id_lista, id_conteudo)
);



-- Tabela: avaliacao


CREATE TABLE avaliacao (
    id_avaliacao SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES usuario(id_usuario),
    id_conteudo INT NOT NULL REFERENCES conteudo(id_conteudo),
    nota NUMERIC(2,1) CHECK (nota >= 0 AND nota <= 5)
);



-- Tabela: historico


CREATE TABLE historico (
    id_historico SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES usuario(id_usuario),
    id_conteudo INT NOT NULL REFERENCES conteudo(id_conteudo),
    data_assistido TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



-- Tabela: historico_assinatura 

CREATE TABLE historico_assinatura (
	id_assinatura_historico serial4 NOT NULL,
	id_assinatura int4 NOT NULL REFERENCES assinatura(id_assinatura),
	acao varchar(20) NOT NULL,
	data_registro timestamp DEFAULT CURRENT_TIMESTAMP,
	detalhe text,
	CONSTRAINT historico_assinatura_pkey PRIMARY KEY (id_assinatura_historico)
);






