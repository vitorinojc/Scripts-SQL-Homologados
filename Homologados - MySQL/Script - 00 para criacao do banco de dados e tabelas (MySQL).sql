/* Centro Universitário FMU
  CURSOS		:	BEL.EM CIENCIA DA COMPUTACAO	
					BEL.EM SISTEMAS DE INFORMACAO
					CST EM ANALISE E DESENVOLVIMENTO DE SISTEMAS
					CST EM GESTAO DA TECNOLOGIA DA INFORMACAO
					CST EM BIG DATA E INTELIGÊNCIA ANALÍTICA
					CST EM ANALISE E DESENVOLVIMENTO DE SISTEMAS - HIBRIDO
					CST EM GESTAO DA TECNOLOGIA DA INFORMACAO - HIBRIDO
					CTS EM SISTEMAS PARA INTERNET
    DISCIPLINAS	:- 	Banco de Dados  / Práticas de Banco de Dados
    Objetivo do
    do Script    :  	Criaçao do banco de dados e tabelas para suporte às
                   aulas
    Segundo Semestre 2021
 
  CRIAÇÃO DO DATABASE SE ELE NÃO EXISTIR
 */
# EXISTS é um operador lógico do SQL ISO usado para verificar se determinadas
# condições são TRUE ou FALSE
# No exemplo abaixo junto com o operador NOT, retorna TRUE caso o banco de dados
# não exista e FALSE caso contrário.
CREATE DATABASE IF NOT EXISTS BancoDadosFMU20212;
--
# CRIAÇÃO DO SCHEMA
# Dar foco para o DATABASE que queremos criar o SCHEMA
USE BancoDadosFMU20212;
--
# Inicio do próximo lote de comandos
--
CREATE SCHEMA IF NOT EXISTS grp01;
USE BancoDadosFMU20212;
--
# Inicio do próximo lote de comandos para criação de TABELAS
--
# Criação da tabela grp01.CURSO
--
CREATE TABLE grp01.CURSO
(
	codcurso			int   		not null,
	siglacurso      	varchar(10) not null,
	nomecurso			varchar(50)	not null,
	integralizacao		smallint	not null,
	autorizacao			date		not null,
	reconhecimento		date				,
	notareconhecimento  decimal(5,2)not null,
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
);
/* É necessário aqui uma observação sobre a definição da chave primária
   Na frase: CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
             CONSTRAINT é o comando para definição de uma chave primária (PK) ou
			            chave estrangeira (FK)
			 PK_CURSO_codcurso é o nome da chave primária. É um mnemônico que
			 facilita a identificação da chave, vez que
			 PK refere-se ao tipo de caso, neste caso chave primária
			 CURSO refere-se a qual tabela pertence a chave primária
			 codcurso é a coluna selecionada para receber este status, isto é,
			 chave primária.
			 PRIMARY KEY é a definição da chave
*/	
--
# Criacao da tabela DEPARTAMENTO
--
CREATE TABLE grp01.DEPARTAMENTO
(
	coddepto		int			not null,
	nomedepto		varchar(50)	not null,
	codfaculdade	int			not null,
	codcoordenador	int			not null,
	CONSTRAINT PK_DEPARTAMENTO_coddepto PRIMARY KEY (coddepto)
);


--
# Criação da tabela PROFESSOR
--
CREATE TABLE grp01.PROFESSOR
(
	codprofessor	int	not     null,
	nomeprof		varchar(40)	not null,
	titulacao 		varchar(12) not null,
	coddepto		int			not null,
	CONSTRAINT PK_PROFESSOR_codprofessor 	PRIMARY KEY (codprofessor),
	CONSTRAINT FK_PROFESSOR_coddepto 		FOREIGN KEY (coddepto) REFERENCES grp01.DEPARTAMENTO (coddepto)
);
--
# Criacao da tabela DISCIPLINA
--
CREATE TABLE grp01.DISCIPLINA
(
	coddisciplina	int			not null,
	chavedisciplina varchar(17)	not null,
	codcurso		int			not null,
	coddepto		int			not null,
	nomedisciplina	varchar(50)	not null,
	seriecurso      smallint    not null,
	CONSTRAINT PK_DISCIPLINA_coddisciplina 	PRIMARY KEY (coddisciplina),
	CONSTRAINT FK_DISCIPLINA_codcurso 		FOREIGN KEY (codcurso) REFERENCES grp01.CURSO(codcurso),
	CONSTRAINT FK_DISCIPLINA_coddepto 		FOREIGN KEY (coddepto) REFERENCES grp01.DEPARTAMENTO(coddepto)
);

--
# Criação da tabela MATRICULA
--
CREATE TABLE grp01.MATRICULA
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
	situacao		varchar(11) not null,
	CONSTRAINT PK_MATRICULA_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_MATRICULA_codcurso		FOREIGN KEY (codcurso) 		REFERENCES grp01.CURSO (codcurso),
	CONSTRAINT FK_MATRICULA_coddisciplina	FOREIGN KEY (coddisciplina) REFERENCES grp01.DISCIPLINA (coddisciplina)
);
--
# Criação da tabela GENERO
--
CREATE TABLE grp01.GENERO
(	
	codgenero		smallint		not null,	
	genero			varchar(070)	not null,
--	descricao		varchar(200),
	CONSTRAINT PK_GENERO_codgenero PRIMARY KEY (codgenero)	
);
--
# Criação da tabela ESTADOCIVIL
--
CREATE TABLE grp01.ESTADOCIVIL
(	
	codecivil		smallint	not null,	
	estadocivil		varchar(10)	not null,
	CONSTRAINT PK_GENERO_codecivil PRIMARY KEY (codecivil)
);
--
# Criação da tabela ALUNO
--
CREATE TABLE grp01.ALUNO
(
	ra       	int 			not null,
	nomealuno 	varchar(100) 	not null,
	codcurso  	int 			not null,
	sexo      	smallint 		not null,
	estadocivil char(05) 		not null,
	datanasc 	date 			not null,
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
	situacao    varchar(11) not null,
	CONSTRAINT PK_ALUNO_ra       PRIMARY KEY (ra),
	CONSTRAINT FK_ALUNO_codcurso FOREIGN KEY (codcurso) REFERENCES grp01.CURSO  (codcurso),
	CONSTRAINT FK_ALUNO_sexo	 FOREIGN KEY (sexo) 	REFERENCES grp01.GENERO (codgenero)	
);
/* É necessário aqui uma observação sobre a definição da chave estrangeira
   Na frase: CONSTRAINT FK_ALUNO_codcurso FOREIGN KEY(codcurso) REFERENCES grp01.CURSO(codcurso)
             CONSTRAINT é o comando para definição de uma chave primária (PK) ou
			            chave estrangeira (FK)
			 FK_ALUNO_codcurso é o nome da chave primária. É um mnemônico que
			 facilita a identificação da chave, vez que
			 FK refere-se ao tipo de caso, neste caso chave estrangeira
			 ALUNO refere-se a qual tabela pertence a chave estrangeira
			 codcurso é a coluna selecionada para receber este status, isto é,
			 chave estrangeira.
			 FOREIGN KEY é a definição da chave estrangeira
			 REFERENCES é o parâmetro para estabelecer a relação / associação entre
			 as tabelas: ALUNO e CURSO
*/			

--
# Criação da tabela BOLETIM
--
CREATE TABLE grp01.BOLETIM
(
	chavematricula	char(15)	not null,
	codmatricula 	char(11) 	not null,
	ra				int  		not null,
	codcurso 		int 		not null,
	serie 			smallint 	not null,
	coddisciplina	int			not null,
	sigladisciplina	varchar(17) not null,
	notan1			decimal(5,2),
	notan2			decimal(5,2),
	notaaps			decimal(5,2),
	CONSTRAINT PK_BOLETIM_codmatricula	 	PRIMARY KEY (codmatricula),
	CONSTRAINT FK_BOLETIM_codcurso 			FOREIGN KEY (codcurso)      REFERENCES grp01.CURSO (codcurso),
	CONSTRAINT FK_BOLETIM_coddisciplina     FOREIGN KEY (coddisciplina) REFERENCES grp01.DISCIPLINA (coddisciplina)
);

--
# Criação da tabela GRADE
--
CREATE TABLE grp01.GRADE
(
	codmatricula 	char(11) 	not null,
	chavematricula	char(15) 	not null,
	unidade			varchar(10) not null,
	codcoordenador 	int 		not null,
	siglacurso      char(06)	not null,
	codcurso		char(03) 		not null,
	serie 			smallint 	not null,
	coddisciplina	int 		not null,
	anoagenda 		int 		not null,
	semletivo		smallint 	not null,
	sigladisciplina varchar(18) not null,
	codturma		char(07)	not null,
	siglaturno 		char(02)	not null,
	horario			char(12)	not null,
	diasemana 		varchar(13) not null,
	codprofessor 	int 		not null,
	titulacao		varchar(13) not null,
	CONSTRAINT PK_GRADE_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_GRADE_codcoordenador 	FOREIGN KEY (codcoordenador) REFERENCES grp01.PROFESSOR  (codprofessor),
	CONSTRAINT FK_GRADE_coddisciplina 	FOREIGN KEY (coddisciplina)  REFERENCES grp01.DISCIPLINA (coddisciplina),
	CONSTRAINT FK_GRADE_codprofessor 	FOREIGN KEY (codprofessor)   REFERENCES grp01.PROFESSOR (codprofessor)
);