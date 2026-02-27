/* Dado o script abaixo, elabore uma query que mostre ra, nomealuno, codmatricula
 e permita identificar quais ALUNOS não estao matriculados. Utilize a junção externa LEFT JOIN.
======================================================================================
 FMU - Faculdades Metropolitanas Unidas
   Cursos	  : CST em Análise e Desenvolvimentão de Sistemas
                CST em Sistemas para Internet
			    CST em BIG DATA
			    CST em Gestão da Tecnologia da Informação
			    BEL em Sistemas de Informação
			    BEL em Ciência da Computação
    Disciplina: Banco de Dados
    Objetivo  : Criar o Banco de Dados e Tabelas para suporte ao curso de SQL
    Data      : Segundo Semestre 2023

    CRIAÇÃO DO DATABASE SE ELE NÃO EXISTIR
--*/
CREATE DATABASE BDFmuTerNoite
GO
-- Slides 90 a 92
-- CRIAÇÃO DO SCHEMA
-- Dar foco para o DATABASE que queremos criar o SCHEMA
USE BDFmuTerNoite;
-- O comando GO é usado para agrupar comandos SQL em lotes que são enviados jáuntos ao servidor
GO
--
-- Inicio do próximo lote de comandos
-- Slides 93 a 116
EXEC('CREATE SCHEMA tQuaNoite')
GO
USE BDFmuTerNoite;
GO
--
-- Inicio do próximo lote de comandos para criação de TABELAS
--
/* O lote de instruções linhas 53 a 63 são opcionais.
   Este lote de comando que tem inicio na linha 53, começa testando se
   se a TABELA que queremos criar EXISTE.
   Se a função OBJECT_ID retornar NULL, significa que a TABELA no EXISTE,
   casão contrário a tabela já existe e então precisamos excluí-la antes de
   recriá-la
*/
CREATE TABLE tQuaNoite.MATRICULA
(
	chavematricula 	char(15) 	not null,
	codmatricula 	char(11) 	not null,
	ra				int		 	not null,
	codcurso		int		 	not null,
	serie 			smallint 	not null,
	codturno 		smallint 	not null,
	codunidade 		smallint 	not null,
	unidade 		varchar(10) not null,
	codturma 		char(07) 	not null,
	siglaturno 		char(02)	not null,
	tipocurso 		varchar(12) not null,
	datamatricula 	date 		not null,
	coddisciplina 	int 		not null,
	acrondisciplina varchar(17) not null,
	situacao		varchar(11) not null
	CONSTRAINT PK_MATRICULA_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_MATRICULA_codcurso		FOREIGN KEY (codcurso) 		REFERENCES tQuaNoite.CURSO (codcurso),
	CONSTRAINT FK_MATRICULA_coddisciplina	FOREIGN KEY (coddisciplina) REFERENCES tQuaNoite.DISCIPLINA (coddisciplina)
);
CREATE TABLE tQuaNoite.ALUNO
(
	ra       	int 			not null,
	nomealuno 	varchar(100) 	not null,
	codcurso  	int 			not null,
	sexo      	smallint 		not null,
	estadocivil char(05) 		not null,
	idade       smallint 		not null,
	logradouro 	varchar(16),
	endereco 	varchar(100),
	numero 		smallint,
	complemento varchar(100),
	bairro 		varchar(60),
	cidade 		varchar(40),
	uf 			varchar(03),
	regiao 		varchar(16),
	pais 		char(02),
	cep 		char(08),
	email 		varchar(60),
	telefone 	varchar(20),
	situacao    varchar(11) 	not null
	CONSTRAINT PK_ALUNO_ra       PRIMARY KEY (ra),
	CONSTRAINT FK_ALUNO_codcurso FOREIGN KEY (codcurso) REFERENCES tQuaNoite.CURSO  (codcurso),
	CONSTRAINT FK_ALUNO_sexo	 FOREIGN KEY (sexo) 	REFERENCES tQuaNoite.GENERO (codgenero)	
);
