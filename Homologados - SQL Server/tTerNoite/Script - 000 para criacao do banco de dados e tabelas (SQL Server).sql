/* Script name:Script - 000 para criacao do banco de dados e tabelas (SQL Server).sql
   FMU - Faculdades Metropolitanas Unidas
   Cursos		:CST em Análise e Desenvolvimentão de Sistemas
				 CST em Sistemas para Internet
				 BEL em Sistemas de Informação
				 BEL em Ciência da Computação
				 CST em BIG DATA
    Disciplina	:	Banco de Dados
    Objetivo  : Criar o Banco de Dados e Tabelas para suporte ao curso de SQL
    Data: Segundo     Semestre 2023
	      Revisado em Outubro/2023
	Requisitos para rodar este Script
	*
	1. Habilite o modo full-text na sua instancia do SQL Server
    *
    2. Copie e cole este Script na janela de consulta do SQL Server Management Studio e;
	*
	Habilite o modo SQLCMD no menu de consulta 
	*
    3. Configure as seguintes variáveis de ambiente para 
	   a)o caminho / local dos arquivos com os dados de origem (csv)
	   b)o nome do banco de dados destino
	   c)o nome do schema
===============================================================================================
Obs:
	Caso não saiba como habilitar o full-text e o SQLCMD, acesse no 
	Ambiente de Aprendizagem (Moodle) o documento:
	"Orientações para rodar o "Script - 000 para criacao e população 
	 do banco de dados e tabelas (SQL Server)"
================================================================================================		 
--*/
-- Limpar o buffer / buffer pool / cache
CHECKPOINT
DBCC DROPCLEANBUFFERS
DBCC FREEPROCCACHE
/* Declarar a atribuir valores às variáveis globais
   O comando `:setvar` é usado para declarar e atribuir valores às variáveis local no scripts.
*/
:setvar SqlSamplesSourceDataPath "C:\BDFmuSexNoite\"
:setvar DatabaseName "BDFmuSexNoite"
:setvar SchemaName   "tSexNoite"
:setvar LangDefault  "us_english"
/* A Linha 49 contem uma configuração para o formado da data.Estas instruções fazem parte
   do TRANSACT SQL.
   Por padrão (Default) o SQL Server define as datas no formato yyyy-mm-dd, considerando que
   na nossa base de dados as datas estão no padrão dd-mm-yy, precisamos utilisar a configuração
   da linha 49. Mais informações sobre combinações de formato, acessa as páginas do SQL Server
*/
IF EXISTS
/* Esta função verifica se a linguagem default do SQL Server
   é us_english. Em caso positivo, a linha 54 é executada, 
   caso contrário o bloco definido nas linhas 53 a 55 será
   ignorado.
*/
   (	 
     SELECT [name]
	 FROM   [sys].[syslanguages]
     WHERE  [name] = N'$(LangDefault)'
	) 
	BEGIN
	-- Altera o padrão de exibição de datas.
		SET DATEFORMAT dmy;
	END
GO
--CRIAÇÃO DO DATABASE SE ELE NÃO EXISTIR	
IF EXISTS
   (
--	Esta parte do Script verifica nos objetos do dicionário de dados que
--	se encontram no master.dbo chamado de sysdatabases se existe
-- 	Banco de Dados com o nome definido da cláusula WHERE
-- 	Se sim ele executa as instruções logo abaixo da instrução CREATE DATABASE.
	 SELECT [name]
	 FROM [master].[sys].[databases]
     WHERE [name] = N'$(DatabaseName)'
    )
    BEGIN
		/* Em algumas situações quando tentamos DROP(ar) um banco de dados a ação poderá não ter sucesso pelos motivos:
		   1) Existem usuários conectados no banco de dados
		   2) A execução e resultado de um SELECT poderão estar no CACHE, BUFFER ou BUFFER pool
		   Assim sendo precisamos do código declarado nas linhas 81 até 90 para termos sucesso.
		*/
		DECLARE @kill varchar(8000) = '';  
		/*Esta linha declara uma variável chamada @kill que é usada para armazenar os comandos KILL que serão gerados.
		  A instrução KILL encerra um processo / instancia de usuário baseado na ID da sessão
		 */
		SELECT @kill = @kill + 'kill ' + CONVERT(varchar(5), session_id) + ';' 
		/* Esta linha constrói a string @kill adicionando um comando KILL para cada sessão que está conectada ao 
		   banco de dados especificado. 
		   A função CONVERT é usada para converter a ID da sessão (que é um número) em uma string.
		*/		
		FROM sys.dm_exec_sessions
		/* Esta parte da consulta seleciona todas as sessões do banco de dados especificado. 
		   sys.dm_exec_sessions é uma view de gerenciamento dinâmico que retorna uma linha por sessão de usuário autônomo no 
		   SQL Server. db_id('$(DatabaseName)')
		*/
		WHERE database_id  = db_id('$(DatabaseName)') AND session_id <> @@SPID
		/* b_id('$(DatabaseName)') retorna o ID do banco de dados especificado.
		@@SPID é uma função do sistema que retorna a ID da sessão atual1. 
		Ao adicionar AND session_id <> @@SPID à cláusula WHERE, o script exclui a sessão atual da 
		lista de sessões a serem terminadas.
		*/
		EXEC(@kill);
		/*Finalmente, esta linha executa os comandos KILL armazenados na variável @kill.*/
		-- Define o banco de dados para o modo de usuário único e descarta o banco de dados
		USE master;
		ALTER DATABASE [$(DatabaseName)]
		/* Coloca o banco de dados em modo de usuário único e terminar todas as outras conexões. 
		   Depois disso, será possível excluir o banco de dados usando o comando DROP DATABASE [$(DatabaseName)]
		*/
		SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
		DROP DATABASE [$(DatabaseName)];
	END
GO
CREATE DATABASE $(DatabaseName);
GO
--
-- CRIAÇÃO DO SCHEMA
-- Dar foco (alterar o contexto) para o DATABASE que queremos criar o SCHEMA
   USE $(DatabaseName);
-- O comando GO é usado para agrupar comandos SQL em lotes que são enviados jáuntos ao servidor
GO
--
-- Inicio do próximo lote de comandos
-- 
IF NOT EXISTS
	(
--	Esta parte do Script verifica nos objetos do dicionário de dados que
--	se encontram não sys.schemas se existe o SCHEMA com o nome definido da cláusula WHERE
-- 	Se sim ele executa as instruções logo abaixo da instrução CREATE SCHEMA.
	  SELECT SCHEMA_ID
	  FROM sys.schemas
	  WHERE [name] = N'$(SchemaName)'
	)
EXEC('CREATE SCHEMA $(SchemaName)')
GO
USE $(DatabaseName);
GO
--
-- Inicio do próximo lote de comandos para criação de TABELAS
--
/* O lote de instruções linhas 152 a 159 são opcionais.
   Este lote de comando que tem inicio na linha 152, começa testando se
   se a TABELA que queremos criar EXISTE.
   Se a função OBJECT_ID retornar NULL, significa que a TABELA não EXISTE,
   caso contrário a tabela já existe e então precisamos excluí-la antes de
   recriá-la
   prefixo N é utilizando quando os parâmetros são do tipo nvarchar, nchar ou ntext. 
   Estes tipos de dados utilizam um conjunto de caracteres UNICODE UCS-2 que são utilizados 
   quando há alguns idiomas que possuem caracteres especiais no alfabeto, 
   como por exemplo: portugues,polônes, japonês, dentre outros
*/
IF OBJECT_ID(N'$(SchemaName).CURSO','U') IS NOT NULL
/* 	OBJECT_ID é uma função do T-SQL que identifica se objetos de dados
-- 	como tabela, views, indices existe. onde:
	'U' é um object type que faz referencia a uma TABELA,
  	'V' é um object type que faz referencia a uma View,ele
	'P' é um object type que faz referencia a "store procedure", etc..
*/
	DROP TABLE $(SchemaName).CURSO;
	GO
--
-- Criação da tabela N'$(SchemaName)'.CURSO
--
--
-- Criação da tabela $(SchemaName).CURSO
--
CREATE TABLE $(SchemaName).CURSO
(
	codcurso			int			not null,
	siglacurso      	varchar(10) not null,
	nomecurso			varchar(60)	not null,
	integralizacao		smallint	not null,
	autorizacao			date		not null,
	reconhecimento		date				,
	notareconhecimento  decimal(5,2)not null,
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
);
GO
/* é necessário aqui uma observação sobre a definição da chave primária
   Na frase: CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
             CONSTRAINT é o comando para definição de uma chave primária (PK) ou
			            chave estrangeira (FK)
			 PK_CURSO_codcurso é o nome da chave primária. é um mnemônico que
			 facilita a identificação da chave, vez que
			 PK refere-se ao tipo de chave, neste caso (PRIMARY KEY) chave primária
			 CURSO refere-se a qual tabela pertence a (PRIMARY KEY) chave primária
			 codcurso é a coluna selecionada para receber este status, isto é,
			 (PRIMARY KEY) chave primária.
			 PRIMARY KEY é a definição da chave
*/
--
--Criacao da tabela VALORCURSO
/* Cabe aqui uma observação com relação a esta tabela. Note que a coluna codcurso
   foi declarada com PK e FK ao mesmo tempo.
   Em alguns projetos esta estratégia será necessária
*/
CREATE TABLE $(SchemaName).VALORCURSO
(
	codcurso	int				not null,
	semletivo	smallint 		not null,
	ano			smallint 		not null,
	valor		decimal(8,2)	not null,
	majoracao	DATE 			not null,
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_VALORCURSO_codcurso PRIMARY KEY (codcurso),
	CONSTRAINT FK_VALORCURSO_codcurso FOREIGN KEY (codcurso) REFERENCES $(SchemaName).CURSO(codcurso)
    /*Cabe aqui uma explicação do comando da linha 18, onde definimos uma FOREIGN KEY
      CONSTRAINT Esta é uma palavra-chave SQL que permite definir uma restrição (regra) em uma coluna de uma tabela. As restrições são 
	  usadas para limitar o tipo de dados que podem ser inseridos em uma tabela.
	  FK_VALORCURSO_codcurso é o é um mnemônico que representa o nome da chave que facilita a identificação da chave, vez que:
	  FK 					:(FOREIGN KEY) indefica uma chave estrangeira
	  VALORCURSO			: é o nome da tabela cuja chave estrangeira está sendo vinculada
	  codcurso 				: é a coluna eleita para chave estrangeira
	  FOREIGN KEY (codcurso): Esta é a definição da chave estrangeira. A chave estrangeira é uma coluna ou um conjunto de colunas usadas
							  para estabelecer um link entre os dados em duas tabelas. Neste caso, a coluna `codcurso` na tabela atual está 
							  sendo definida como a chave estrangeira.
	  REFERENCES 			: Esta é a definição da referência da chave estrangeira. A palavra-chave `REFERENCES` é usada para estabelecer a
							  relação entre a chave estrangeira e uma coluna em outra tabela.
	  $(SchemaName).CURSO(codcurso): Neste caso, a coluna `codcurso` na tabela `CURSO` do esquema `$(SchemaName)` está sendo referenciada.
    Portanto, essa declaração está criando uma restrição de chave estrangeira na coluna `codcurso`, que referencia a coluna `codcurso` na tabela `CURSO` do esquema `$(SchemaName)`. Isso significa que qualquer valor que você tentar inserir na coluna `codcurso` deve já existir na coluna `codcurso` da tabela `CURSO`.
	*/
);
GO	
--
--Criacao da tabela BOLSA
--
CREATE TABLE $(SchemaName).BOLSA
(
	codbolsa	int				not null,
	tipobolsa	varchar(20)		not null,
	desconto	decimal(3,2)	not null
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_BOLSA_codbolsa PRIMARY KEY (codbolsa)
);
GO
--
--Criacao da tabela DEPARTAMENTO
--
CREATE TABLE $(SchemaName).DEPARTAMENTO
(
	coddepto		int			not null,
	nomedepto		varchar(50)	not null,
	codfaculdade	int			not null,
	codcoordenador	int			not null
	CONSTRAINT PK_DEPARTAMENTO_coddepto PRIMARY KEY (coddepto)
);
GO
--
--Criacao da tabela UNIDADE
--
CREATE TABLE $(SchemaName).UNIDADE
(
	codunidade		int 		not null,
	nomeunidade		varchar(15)	not null
	CONSTRAINT PK_UNIDADE_codunidade PRIMARY KEY (codunidade)
);
GO
--
--Criacao da tabela FACULDADE
--
CREATE TABLE $(SchemaName).FACULDADE
(
	codfaculdade	int			not null,
    siglafaculdade  char(05)  	not null,
	nomefaculdade	varchar(50)	not null,
	codunidade		int 		not null,
	endereco 		varchar(80)	not null,
	CONSTRAINT PK_FACULDADE_codfaculdade PRIMARY KEY (codfaculdade),
	CONSTRAINT FK_FACULDADE_codunidade   FOREIGN KEY (codunidade) REFERENCES $(SchemaName).UNIDADE (codunidade) 
);
GO
--
-- Criação da tabela TITULACAO
--
CREATE TABLE $(SchemaName).TITULACAO
(
	codtitulacao 	int			not null,
	titulacao		varchar(35)	not null
	CONSTRAINT PK_TITULACAO_codtitulacao 	PRIMARY KEY (codtitulacao)
);
GO
--
-- Criação da tabela REGIMETRABALHO
--
CREATE TABLE $(SchemaName).REGIMETRABALHO
(
	codregime 	int			not null,
	regime		varchar(15)	not null,
	qtdehora    int			not null
	CONSTRAINT PK_REGIMETRABALHO_codregime 	PRIMARY KEY (codregime)
);
GO
--
-- Criação da tabela PROFESSOR
--
CREATE TABLE $(SchemaName).PROFESSOR
(
	codprofessor	int			not null,
	nomeprof		varchar(50)	not null,
	datnasc			date 		not null,
	codgenero 		int 		not null,
	datadmissao		date 		not null,
	codtitulacao 	int			not null,
	coddepto		int			not null,
	codregime		int			not null
	CONSTRAINT PK_PROFESSOR_codprofessor 	PRIMARY KEY (codprofessor),
	CONSTRAINT FK_PROFESSOR_coddepto 		FOREIGN KEY (coddepto) 		REFERENCES $(SchemaName).DEPARTAMENTO (coddepto),
	CONSTRAINT FK_PROFESSOR_codtitulacao	FOREIGN KEY (codtitulacao) 	REFERENCES $(SchemaName).TITULACAO (codtitulacao),
	CONSTRAINT FK_PROFESSOR_codregime		FOREIGN KEY (codregime) 	REFERENCES $(SchemaName).REGIMETRABALHO (codregime)
);
GO
--
-- Criação da tabela TIPOCURSO
--
CREATE TABLE $(SchemaName).TIPOCURSO
(
	codtipocurso 	int			not null,
	tipocurso		varchar(32)	not null
	CONSTRAINT PK_TIPOCURSO_codtipocurso 	PRIMARY KEY (codtipocurso)
);
GO
--
-- Criação da tabela PAGAMENTO
--
CREATE TABLE $(SchemaName).PAGAMENTO
(
	codpagamento	int			not null,
	codtipocurso 	int			not null,
	codtitulacao	int			not null,
	valorhoraaula   decimal(6,2)not null
	CONSTRAINT PK_PAGAMENTO_codpagamento 	PRIMARY KEY (codpagamento),
	CONSTRAINT FK_TIPOCURSO_codtipocurso	FOREIGN KEY (codtipocurso) REFERENCES $(SchemaName).TIPOCURSO(codtipocurso),
	CONSTRAINT FK_TITULACAO_codtitulacao	FOREIGN KEY (codtitulacao) REFERENCES $(SchemaName).TITULACAO(codtitulacao)	
);
GO
--
-- Criacao da tabela DISCIPLINA
--
CREATE TABLE $(SchemaName).DISCIPLINA
(
	coddisciplina	int			not null,
	chavedisciplina varchar(17)	not null,
	codcurso		int			not null,
	coddepto		int			not null,
	nomedisciplina	varchar(80)	not null,
	seriecurso      smallint    not null
	CONSTRAINT PK_DISCIPLINA_coddisciplina 	PRIMARY KEY (coddisciplina),
	CONSTRAINT FK_DISCIPLINA_codcurso 		FOREIGN KEY (codcurso) REFERENCES $(SchemaName).CURSO(codcurso),
	CONSTRAINT FK_DISCIPLINA_coddepto 		FOREIGN KEY (coddepto) REFERENCES $(SchemaName).DEPARTAMENTO(coddepto)
);
GO
--
--Criação da tabela MATRICULA
--
CREATE TABLE $(SchemaName).MATRICULA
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
	situacao		varchar(11) not null
	CONSTRAINT PK_MATRICULA_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_MATRICULA_codcurso		FOREIGN KEY (codcurso) 		REFERENCES $(SchemaName).CURSO (codcurso),
	CONSTRAINT FK_MATRICULA_coddisciplina	FOREIGN KEY (coddisciplina) REFERENCES $(SchemaName).DISCIPLINA (coddisciplina),
	CONSTRAINT FK_MATRICULA_codunidade   	FOREIGN KEY (codunidade) 	REFERENCES $(SchemaName).UNIDADE (codunidade)
);
GO
--
-- Criação da tabela GENERO
--
CREATE TABLE $(SchemaName).GENERO
(	
	codgenero		int				not null,	
	genero			varchar(070)	not null,
	descricao		varchar(200)
	CONSTRAINT PK_GENERO_codgenero PRIMARY KEY (codgenero)	
);
GO
--
-- Criação da tabela ESTADOCIVIL
--
CREATE TABLE $(SchemaName).ESTADOCIVIL
(	
	codecivil		smallint	not null,	
	estadocivil		varchar(12)	not null
	CONSTRAINT PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil)
);
GO
--
--Criação da tabela ALUNO
--
CREATE TABLE $(SchemaName).ALUNO
(
	ra       	int 			not null,
	nomealuno 	varchar(100) 	not null,
	codcurso  	int 			not null,
	codgenero   int 			not null,
	codecivil 	int 			not null,
	datnasc 	date	 		not null,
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
	CONSTRAINT PK_ALUNO_ra       	PRIMARY KEY (ra),
	CONSTRAINT FK_ALUNO_codcurso	FOREIGN KEY (codcurso) 		REFERENCES $(SchemaName).CURSO  (codcurso),
	CONSTRAINT FK_ALUNO_codgenero	FOREIGN KEY (codgenero) 	REFERENCES $(SchemaName).GENERO (codgenero)	
);
GO
/* é necessário aqui uma observação sobre a definição da chave estrangeira
   Na frase: CONSTRAINT FK_ALUNO_codcurso FOREIGN KEY(codcurso) REFERENCES $(SchemaName).CURSO(codcurso)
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
CREATE TABLE $(SchemaName).BOLSISTA
(
	ra       	int 			not null,
	codcurso  	int 			not null,
	codbolsa   	int 		    not null
	CONSTRAINT PK_BOLSISTA_ra       PRIMARY KEY (ra),
	CONSTRAINT FK_BOLSISTA_codcurso FOREIGN KEY (codcurso)  REFERENCES $(SchemaName).CURSO (codcurso),
	CONSTRAINT FK_BOLSISTA_codbolsa	FOREIGN KEY (codbolsa)	REFERENCES $(SchemaName).BOLSA (codbolsa)	
);
GO
--
-- Criação da tabela BOLETIM
--
CREATE TABLE $(SchemaName).BOLETIM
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
	notaaps			decimal(5,2)
	CONSTRAINT PK_BOLETIM_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_BOLETIM_codcurso 			FOREIGN KEY (codcurso)      REFERENCES $(SchemaName).CURSO (codcurso),
	CONSTRAINT FK_BOLETIM_coddisciplina     FOREIGN KEY (coddisciplina) REFERENCES $(SchemaName).DISCIPLINA (coddisciplina)
);
GO
--
--Criação da tabela GRADE
--
CREATE TABLE $(SchemaName).GRADE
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
	codtitulacao	int 		not null
	CONSTRAINT PK_GRADE_chavematricula 	PRIMARY KEY (chavematricula),
	CONSTRAINT FK_GRADE_codcoordenador 	FOREIGN KEY (codcoordenador) REFERENCES $(SchemaName).PROFESSOR  (codprofessor),
	CONSTRAINT FK_GRADE_coddisciplina 	FOREIGN KEY (coddisciplina)  REFERENCES $(SchemaName).DISCIPLINA (coddisciplina),
	CONSTRAINT FK_GRADE_codprofessor 	FOREIGN KEY (codprofessor)   REFERENCES $(SchemaName).PROFESSOR (codprofessor),
	CONSTRAINT FK_GRADE_codtitulacao 	FOREIGN KEY (codtitulacao)   REFERENCES $(SchemaName).TITULACAO (codtitulacao)
);
GO
/*
===============================================================================================
População das tabelas
Todas as tabelas serão populadas utilizando o recurso BULK INSERT
que permite a inserção de blocos de mais de 1000 linhas nas tabelas
===============================================================================================
 - População da tabela CURSO
*/
PRINT 'Loading [$(SchemaName)].[CURSO]';
--
BULK INSERT $(SchemaName).[CURSO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)CURSO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/* Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-SECOND
    omitir esta linha
*/
 FIRSTROW		=2,
  -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '1252',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)matriERROS.txt'
);
GO
/*
===============================================================================================
População da tabela GENERO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[GENERO]';
--
BULK INSERT $(SchemaName).[GENERO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)GENERO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-SECOND
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)genERROS.txt'
);
GO
/*
===============================================================================================
População da tabela ESTADO CIVIL
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[ESTADO CIVIL]';
BULK INSERT $(SchemaName).[ESTADOCIVIL]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)ESTADOCIVIL.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-SECOND
  -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)estcivERROS.txt'
);
GO
/*
===============================================================================================
População da tabela DEPARTAMENTO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[DEPARTAMENTO]';
BULK INSERT $(SchemaName).[DEPARTAMENTO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)DEPARTAMENTO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-SECOND
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)deptERROS.txt'
);
GO
/*
===============================================================================================
População da tabela PROFESSOR
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[PROFESSOR]';
BULK INSERT $(SchemaName).[PROFESSOR]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)PROFESSOR.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '1252',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)profERROS.txt'
);
GO
/*
===============================================================================================
População da tabela DISCIPLINA
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[DISCIPLINA]';
BULK INSERT $(SchemaName).[DISCIPLINA]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)DISCIPLINA.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-SECOND
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)disciERROS.txt'
);
GO
/*
===============================================================================================
População da tabela MATRICULA
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[MATRICULA]';
BULK INSERT $(SchemaName).[MATRICULA]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)MATRICULA.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)matriERROS.txt'
);
GO
/*
===============================================================================================
População da tabela ALUNO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[ALUNO]';
BULK INSERT $(SchemaName).[ALUNO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)ALUNO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)aluERROS.txt'
);
GO
/*
===============================================================================================
População da tabela BOLETIM
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[BOLETIM]';
BULK INSERT $(SchemaName).[BOLETIM]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)BOLETIM.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)gradERROS.txt'
);
GO
/*
===============================================================================================
População da tabela GRADE
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[GRADE]';
BULK INSERT $(SchemaName).[GRADE]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)GRADE.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/ 
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)gradERROS.txt'
);
GO
/*
===============================================================================================
População da tabela BOLSA
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[BOLSA]';
BULK INSERT $(SchemaName).[BOLSA]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)BOLSA.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)gradERROS.txt'
);
GO
/*
===============================================================================================
População da tabela BOLSISTA
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[BOLSISTA]';
BULK INSERT $(SchemaName).[BOLSISTA]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)BOLSISTA.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
 /*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
 */
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)gradERROS.txt'
);
GO
/*
===============================================================================================
População da tabela VALORCURSO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[VALORCURSO]';
BULK INSERT $(SchemaName).[VALORCURSO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)VALORCURSO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)gradERROS.txt'
);
GO
/*
===============================================================================================
População da tabela UNIDADE
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[UNIDADE]';
BULK INSERT $(SchemaName).[UNIDADE]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)UNIDADE.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)unidadeERROS.txt'
);
GO
/*
===============================================================================================
População da tabela FACULDADE
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[FACULDADE]';
BULK INSERT $(SchemaName).[FACULDADE]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)FACULDADE.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)unidadeERROS.txt'
);
GO
/*
===============================================================================================
População da tabela TITULACAO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[TITULACAO]';
BULK INSERT $(SchemaName).[TITULACAO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)TITULACAO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)unidadeERROS.txt'
);
GO
/*
===============================================================================================
População da tabela REGIMETRABALHO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[REGIMETRABALHO]';
BULK INSERT $(SchemaName).[REGIMETRABALHO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)REGIMETRABALHO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)unidadeERROS.txt'
);
GO
/*
===============================================================================================
População da tabela TIPOCURSO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[TIPOCURSO]';
BULK INSERT $(SchemaName).[TIPOCURSO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)TIPOCURSO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)unidadeERROS.txt'
);
GO
/*
===============================================================================================
População da tabela PAGAMENTO
===============================================================================================
*/
PRINT 'Loading $(SchemaName).[PAGAMENTO]';
BULK INSERT $(SchemaName).[PAGAMENTO]
-- Define-se o caminho e nome do arquivo origem.
FROM '$(SqlSamplesSourceDataPath)PAGAMENTO.csv'
WITH
(
 FORMAT = 'CSV',
 DATAFILETYPE	='char',
/*-- Se o arquivo CSV tiver cabeçalho, declara-se a FIRSTROW = 2, caso contrario pode-se 
 -- omitir esta linha
*/
 FIRSTROW		=2,
 -- como o arquivo de origem contém sinais gráficos da nossa lingua, o ideal e utilizar 
 -- códigos UNICODE
 CODEPAGE = '65001',
 -- Entenda-se FIELDTERMINATOR como o caractere separador de campos / colunas
 FIELDTERMINATOR = ';',
 -- Terminador de final de linha, normalmente é \r\n  que em hexadecimal é representado por
 --  0x0a
 ROWTERMINATOR	='0x0a',
 -- Define-se MAXERRORS com um valor alto que é para o BULK INSERT reportar o erro, MASTER
 -- continuar o processo de importação.
 MAXERRORS = 200000,
 -- Definição do caminho e nome do arquivo de erros.
 ERRORFILE='$(SqlSamplesSourceDataPath)unidadeERROS.txt'
);
GO
/*
===================================================================================================
Fim do Script
===================================================================================================
*/