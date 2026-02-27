--	Centro Universitário FMU
-- 	CURSO CST em Análise e Desenvolvimento em Análise de Sistemas
-- 	DISCIPLINA:- Banco de Dados I
-- 	Criaçao do Banco de Dados: [nome do banco]
--	RA	:
--  Nome:
-- 	Primeiro Semestre 2020
--
-- 	Criação do Banco de Dados
--   
--	Criação do SCHEMA
--
USE [nome schema].[nome do banco]
-- Criacao das tabela CURSO
CREATE TABLE grp01.CURSO
(
	codcurso		char(03)	not null,
	nomecurso		varchar(50)	not null,
	integralizacao	smallint	not null,
	autorizacao		date		not null,
	reconhecimento	date,
	CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
);
-- Atenção as instruções a partir da linha 15 até 23 são exemplos
-- para criação das tabelas que foram definidas no exercício ELETROTECNICA.