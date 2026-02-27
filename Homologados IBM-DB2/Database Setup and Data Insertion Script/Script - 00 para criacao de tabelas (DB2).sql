/*
==================================================================================
    SCRIPT                    : creation_script.sql
    AUTOR                      : [Seu Nome Aqui]
    DATA DE CRIAÇÃO            : [Data de Criação Aqui]
    ÚLTIMA ALTERAÇÃO           : 2025-05-13

    OBJETIVO:
    -----------
    Este script cria todas as tabelas para o banco de dados que dara suporte
	às aula de SQL ANSI/ISO e ou PL IBM-DB2

    SGBD E VERSÃO:
    ---------------
    Banco de Dados: IBM-DB2
    Versão: 12.1.1

    SISTEMA OPERACIONAL COMPATÍVEL:
    --------------------------------
    - Windows 10/11
    - Windows Server 2016/2019/2022
    - Linux (RHEL, Oracle Linux, Ubuntu, SUSE)

    HARDWARE SUGERIDO:
    --------------------
    - Processador: Intel Xeon / AMD EPYC
    - Arquitetura: x86_64
    - Núcleos (cores): 8 ou mais
    - Threads: 16 ou mais (com hyper-threading)
    - Memória RAM: 32 GB ou mais
    - Armazenamento: SSD com IOPS alto (preferencialmente NVMe)

    RECURSOS NECESSÁRIOS:
    ----------------------
    - Permissão SYSADM ou SYSCTRL
    - Permissão para criar arquivos e diretórios no sistema
    - Acesso ao DB2 Command Line Processor (CLP)

==================================================================================
*/
--SET AUTOCOMMIT OFF;
--
--Criação do SCHEMA AulaDB
--
--CREATE SCHEMA AulaDB;
--
--Criacao da tabela CURSO
--
CREATE TABLE AulaDB.CURSO
(
	codcurso			int			not null,
	siglacurso      	varchar(10) not null,
	nomecurso			varchar(50)	not null,
	integralizacao		smallint	not null,
	autorizacao			date		not null,
	reconhecimento		date				,
	notareconhecimento  decimal(5,2)not null,
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
);

/* é necessário aqui uma observação sobre a definição da chave primária
   Na frase: CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
             CONSTRAINT é o comando para definição de uma chave primária (PK) ou
			            chave estrangeira (FK)
			 PK_CURSO_codcurso é o nome da chave primária. é um mnemônico que
			 facilita a identificação da chave, vez que
			 PK refere-se ao tipo de caso, neste caso chave primária
			 CURSO refere-se a qual tabela pertence a chave primária
			 codcurso é a coluna selecionada para receber este status, isto é,
			 chave primária.
			 PRIMARY KEY é a definição da chave
*/
--
--Criacao da tabela VALORCURSO
/* Cabe aqui uma observação com relação a esta tabela. Note que a coluna codcurso
   foi declarada com PK e FK ao mesmo tempo.
   Em alguns projetos esta estratégia será necessária
*/
CREATE TABLE AulaDB.VALORCURSO
(
	codcurso	int				not null,
	semletivo	smallint 		not null,
	ano			smallint 		not null,
	valor		decimal(8,2)	not null,
	majoracao	DATE 			not null,
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_VALORCURSO_codcurso PRIMARY KEY (codcurso),
	CONSTRAINT FK_VALORCURSO_codcurso FOREIGN KEY (codcurso) REFERENCES AulaDB.CURSO(codcurso) 
);
	
--
--Criacao da tabela BOLSA
--
CREATE TABLE AulaDB.BOLSA
(
	codbolsa	int				not null,
	tipobolsa	varchar(10)		not null,
	desconto	decimal(3,2)	not null,
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_BOLSA_codbolsa PRIMARY KEY (codbolsa)
);

--
--Criacao da tabela DEPARTAMENTO
--
CREATE TABLE AulaDB.DEPARTAMENTO
(
	coddepto		int			not null,
	nomedepto		varchar(50)	not null,
	codfaculdade	int			not null,
	codcoordenador	int			not null,
	CONSTRAINT PK_DEPARTAMENTO_coddepto PRIMARY KEY (coddepto)
);

--
--Criacao da tabela UNIDADE
--
CREATE TABLE AulaDB.UNIDADE
(
	codunidade		int 		not null,
	nomeunidade		varchar(15)	not null,
	CONSTRAINT PK_UNIDADE_codunidade PRIMARY KEY (codunidade)
);

--
--Criacao da tabela FACULDADE
--
CREATE TABLE AulaDB.FACULDADE
(
	codfaculdade	int			not null,
	nomefaculdade	varchar(50)	not null,
	codunidade		int 		not null,
	endereco 		varchar(60)	not null,
	CONSTRAINT PK_FACULDADE_codfaculdade PRIMARY KEY (codfaculdade),
	CONSTRAINT FK_FACULDADE_codunidade   FOREIGN KEY (codunidade) REFERENCES AulaDB.UNIDADE (codunidade) 
);

--
-- Criação da tabela TITULACAO
--
CREATE TABLE AulaDB.TITULACAO
(
	codtitulacao 	int			not null,
	titulacao		varchar(30)	not null,
	CONSTRAINT PK_TITULACAO_codtitulacao 	PRIMARY KEY (codtitulacao)
);

--
-- Criação da tabela PROFESSOR
--
CREATE TABLE AulaDB.PROFESSOR
(
	codprofessor	int			not null,
	nomeprof		varchar(40)	not null,
	datnasc			date 		not null,
	codgenero 		int 		not null,
	datadmissao		date 		not null,
	codtitulacao 	int			not null,
	coddepto		int			not null,
	CONSTRAINT PK_PROFESSOR_codprofessor 	PRIMARY KEY (codprofessor),
	CONSTRAINT FK_PROFESSOR_coddepto 		FOREIGN KEY (coddepto) REFERENCES AulaDB.DEPARTAMENTO (coddepto),
	CONSTRAINT FK_PROFESSOR_codtitulacao	FOREIGN KEY (codtitulacao) REFERENCES AulaDB.TITULACAO (codtitulacao)
);

--
-- Criação da tabela REGIMETRABALHO
--
CREATE TABLE AulaDB.REGIMETRABALHO
(
	codregime 	int			not null,
	regime		varchar(15)	not null,
	qtdehora    int			not null,
	CONSTRAINT PK_REGIMETRABALHO_codregime 	PRIMARY KEY (codregime)
);

--
-- Criação da tabela TIPOCURSO
--
CREATE TABLE AulaDB.TIPOCURSO
(
	codtipocurso 	int			not null,
	tipocurso		varchar(32)	not null,
	CONSTRAINT PK_TIPOCURSO_codtipocurso 	PRIMARY KEY (codtipocurso)
);

--
-- Criação da tabela PAGAMENTO
--
CREATE TABLE AulaDB.PAGAMENTO
(
	codpagamento	int			not null,
	codtipocurso 	int			not null,
	codtitulacao	int			not null,
	valorhoraaula   decimal(6,2)not null,
	CONSTRAINT PK_PAGAMENTO_codpagamento 	PRIMARY KEY (codpagamento),
	CONSTRAINT FK_TIPOCURSO_codtipocurso	FOREIGN KEY (codtipocurso) REFERENCES AulaDB.TIPOCURSO(codtipocurso),
	CONSTRAINT FK_TITULACAO_codtitulacao	FOREIGN KEY (codtitulacao) REFERENCES AulaDB.TITULACAO(codtitulacao)	
);

--
-- Criacao da tabela DISCIPLINA
--
CREATE TABLE AulaDB.DISCIPLINA
(
	coddisciplina	int			not null,
	chavedisciplina varchar(17)	not null,
	codcurso		int			not null,
	coddepto		int			not null,
	nomedisciplina	varchar(50)	not null,
	seriecurso      smallint    not null,
	CONSTRAINT PK_DISCIPLINA_coddisciplina 	PRIMARY KEY (coddisciplina),
	CONSTRAINT FK_DISCIPLINA_codcurso 		FOREIGN KEY (codcurso) REFERENCES AulaDB.CURSO(codcurso),
	CONSTRAINT FK_DISCIPLINA_coddepto 		FOREIGN KEY (coddepto) REFERENCES AulaDB.DEPARTAMENTO(coddepto)
);

--
--Criação da tabela MATRICULA
--
CREATE TABLE AulaDB.MATRICULA
(
	chavematricula 	char(15) 	not null,
	codmatricula 	char(11) 	not null,
	ra				int		 	not null,
	codcurso		int		 	not null,
	serie 			smallint 	not null,
	codturno 		smallint 	not null,
	codunidade 		int 		not null,
	unidade 		varchar(10) not null,
	codturma 		char(07) 	not null,
	siglaturno 		char(02)	not null,
	tipocurso 		varchar(12) not null,
	datamatricula 	date 		not null,
	coddisciplina 	int 		not null,
	acrondisciplina varchar(17) not null,
	situacao		varchar(11) not null,
	CONSTRAINT PK_MATRICULA_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_MATRICULA_codcurso		FOREIGN KEY (codcurso) 		REFERENCES AulaDB.CURSO (codcurso),
	CONSTRAINT FK_MATRICULA_coddisciplina	FOREIGN KEY (coddisciplina) REFERENCES AulaDB.DISCIPLINA (coddisciplina),
	CONSTRAINT FK_MATRICULA_codunidade      FOREIGN KEY (codunidade)    REFERENCES AulaDB.UNIDADE (codunidade)
);

--
-- Criação da tabela GENERO
--
CREATE TABLE AulaDB.GENERO
(	
	codgenero		smallint		not null,	
	genero			varchar(070)	not null,
--  descricao		varchar(200)
	CONSTRAINT PK_GENERO_codgenero PRIMARY KEY (codgenero)	
);

--
-- Criação da tabela ESTADOCIVIL
--
CREATE TABLE AulaDB.ESTADOCIVIL
(	
	codecivil		lint		not null,	
	estadocivil		varchar(10)	not null,
	CONSTRAINT PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil)
);

--
--Criação da tabela ALUNO
--
CREATE TABLE AulaDB.ALUNO
(
	ra       	int 			not null,
	nomealuno 	varchar(100) 	not null,
	codcurso  	int 			not null,
	sexo	    int 			not null,
	estadocivil int 			not null,
	idade	    smallint 		not null,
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
	situacao    varchar(11) 	not null,
	CONSTRAINT PK_ALUNO_ra       	PRIMARY KEY (ra),
	CONSTRAINT FK_ALUNO_codcurso 	FOREIGN KEY (codcurso)  REFERENCES AulaDB.CURSO  (codcurso),
	CONSTRAINT FK_ALUNO_codgenero	FOREIGN KEY (codgenero) REFERENCES AulaDB.GENERO (codgenero),
	CONSTRAINT FK_ALUNO_codecivil	FOREIGN KEY (codecivil) REFERENCES AulaDB.ESTADOCIVIL (codecivil)	
);

/* é necessário aqui uma observação sobre a definição da chave estrangeira
   Na frase: CONSTRAINT FK_ALUNO_codcurso FOREIGN KEY(codcurso) REFERENCES AulaDB.CURSO(codcurso)
             CONSTRAINT é o comando para definição de uma chave primária (PK) ou
			            chave estrangeira (FK)
			 FK_ALUNO_codcurso é o nome da chave primária. é um mnemônico que
			 facilita a identificação da chave, vez que
			 FK refere-se ao tipo de caso, neste caso chave estrangeira
			 ALUNO refere-se a qual tabela pertence a chave estrangeira
			 codcurso é a coluna selecionada para receber este status, isto é,
			 chave estrangeira.
			 FOREIGN KEY é a definição da chave estrangeira
			 REFERENCES é o parâmetro para estabelecer a relação / assãociação entre
			 as tabelas: ALUNO e CURSO
*/			

--
-- Criação da tabela BOLSISTA
--
CREATE TABLE AulaDB.BOLSISTA
(
	ra       	int 			not null,
	codcurso  	int 			not null,
	codbolsa   	int 		    not null,
	CONSTRAINT PK_BOLSISTA_ra       PRIMARY KEY (ra),
	CONSTRAINT FK_BOLSISTA_codcurso FOREIGN KEY (codcurso)  REFERENCES AulaDB.CURSO (codcurso),
	CONSTRAINT FK_BOLSISTA_codbolsa	FOREIGN KEY (codbolsa)	REFERENCES AulaDB.BOLSA (codbolsa)	
);

--
-- Criação da tabela BOLETIM
--
CREATE TABLE AulaDB.BOLETIM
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
	CONSTRAINT FK_BOLETIM_codcurso 			FOREIGN KEY (codcurso)      REFERENCES AulaDB.CURSO (codcurso),
	CONSTRAINT FK_BOLETIM_coddisciplina     FOREIGN KEY (coddisciplina) REFERENCES AulaDB.DISCIPLINA (coddisciplina)
);

--
--Criação da tabela GRADE
--
CREATE TABLE AulaDB.GRADE
(
	codmatricula 	char(11) 	not null,
	chavematricula	char(15) 	not null,
	unidade			varchar(10) not null,
	codcoordenador 	int 		not null,
	siglacurso      char(06)	not null,
	codcurso		char(03)	not null,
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
	codtitulacao	int 		not null,
	CONSTRAINT PK_GRADE_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_GRADE_codcoordenador 	FOREIGN KEY (codcoordenador) REFERENCES AulaDB.PROFESSOR  (codprofessor),
	CONSTRAINT FK_GRADE_coddisciplina 	FOREIGN KEY (coddisciplina)  REFERENCES AulaDB.DISCIPLINA (coddisciplina),
	CONSTRAINT FK_GRADE_codprofessor 	FOREIGN KEY (codprofessor)   REFERENCES AulaDB.PROFESSOR (codprofessor),
	CONSTRAINT FK_GRADE_codtitulacao 	FOREIGN KEY (codtitulacao)   REFERENCES AulaDB.TITULACAO (codtitulacao)
);