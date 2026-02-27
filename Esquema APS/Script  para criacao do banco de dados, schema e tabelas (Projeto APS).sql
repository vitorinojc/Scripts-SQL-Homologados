/****************************************************************************************
* Script: Script  para criacao do banco de dados, schema e tabelas (Projeto APS).sql
* Descrição: Script para criar o banco de dados, incluindo esquemas e tabelas.
*
* Autor: Nome do Autor
* Data: YYYY-MM-DD
* Versão: 1.0.0
*
* Dependências:
*   - SQL Server versão: 2019 ou superior (ou outra versão específica, se aplicável)
*   - Permissões: O usuário que executa este script deve ter permissões de 'CREATE DATABASE',
*                 'CREATE SCHEMA', 'CREATE TABLE', etc.
*   - Sistema Operacional: Windows Server 2019, Linux Ubuntu 20.04, etc. (se relevante)
*   - Espaço em Disco: X GB de espaço livre para alocação inicial do banco de dados
*   - Configurações de Rede: Acesso adequado ao servidor SQL para conexões remotas (se aplicável)
*   - (Outras dependências específicas do seu ambiente ou requisitos prévios)
*
* Notas:
*   - Este script cria o banco de dados [NomeDoBancoDeDados] com os esquemas e tabelas necessários.
*   - Modifique os nomes de banco de dados, esquemas e tabelas conforme necessário.
****************************************************************************************
	Requisitos para rodar este Script
	1. Habilite o modo SQLCMD no menu de consulta 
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
================================================================================================*/
:setvar SqlSamplesSourceDataPath "C:\BancoDadosAPS\"
:setvar DatabaseName "UpperComputers"
:setvar SchemaName   "aPS223"
:setvar LangDefault  "us_english"
/* A Linha 41 contem uma configuração para o formado da data.Estas instruções fazem parte
   do TRANSACT SQL.
   Por padrão (Default) o SQL Server define as datas no formato yyyy-mm-dd, considerando que
   na nossa base de dados as datas estão no padrão dd-mm-yy, precisamos utilisar a configuração
   da linha 41. Mais informações sobre combinações de formato, acessa as páginas do SQL Server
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
		USE master;
		DROP DATABASE $(DatabaseName)
	END
CREATE DATABASE $(DatabaseName)
GO
-- Slides 90 a 92
-- CRIAÇÃO DO SCHEMA
-- Dar foco para o DATABASE que queremos criar o SCHEMA
USE $(DatabaseName);
-- O comando GO é usado para agrupar comandos SQL em lotes que são enviados jáuntos ao servidor
GO
--
-- Inicio do próximo lote de comandos
-- Slides 93 a 116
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
/* O lote de instruções linhas 108 a 116 são opcionais.
   Este lote de comando que tem inicio na linha 108, começa testando se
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
	DROP TABLE $(SchemaName).RECURSO;
	GO
--
--Criacao da tabela CARGO
--
CREATE TABLE $(SchemaName).CARGO
(
	codcargo		int				not null,
	nomecargo   	varchar(20)		not null,
	descricacargo 	varchar(40)		not null,

	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_CARGO_codcargo PRIMARY KEY (codcargo)
);
GO	
--
--Criacao da tabela TIPOTELEFONE
--
CREATE TABLE $(SchemaName).TIPOTELEFONE
(
	[codtipotel] 			[int] 			NOT NULL,
	[descricaotipo] 		[varchar](30) 	NOT NULL,
	CONSTRAINT PK_TIPOTELEFONE_codtipotel PRIMARY KEY (codtipotel)
);
--
-- Criação da tabela AREATELEFONE
--
CREATE TABLE $(SchemaName).AREATELEFONE
(
	[codarea] 			[int] 			NOT NULL,
	[descricaoarea] 	[varchar](30) 	NOT NULL,
	CONSTRAINT PK_AREATELEFONE_codarea 	PRIMARY KEY (codarea),
);
--
-- Criacao da tabela PAISTELEFONE
--
CREATE TABLE $(SchemaName).PAISTELEFONE
(
	[codpais] 			[int] 			NOT NULL,
	[descricaopais] 	[varchar](17) 	NOT NULL,
	CONSTRAINT PK_PAISTELEFONE_codpais 	PRIMARY KEY (codpais),
);
--
--Criacao da tabela TELEFONE
--
CREATE TABLE $(SchemaName).TELEFONE
(
	codtelefone		int			not null,
	codtipotel		int			not null,
	codarea			int			not null,
	codpais			int			not null,	
	numerotelefone 	varchar(10)	not null
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_TELEFONE_codtelefone PRIMARY KEY (codtelefone),
	CONSTRAINT PK_TELEFONE_codtipotel  FOREIGN KEY (codtipotel) 	REFERENCES $(SchemaName).TIPOTELEFONE 	(codtipotel),
	CONSTRAINT PK_TELEFONE_codarea  FOREIGN KEY (codarea) 			REFERENCES $(SchemaName).AREATELEFONE 	(codarea),
	CONSTRAINT PK_TELEFONE_codpais  FOREIGN KEY (codpais) 			REFERENCES $(SchemaName).PAISTELEFONE 	(codpais),
);
GO
--
--Criação da tabela ENDERECO
--
CREATE TABLE $(SchemaName).ENDERECO
(
	[codend] 			[int] 			NOT NULL,
	[logradouro] 		[varchar](20) 	NOT NULL,
	[nomelogradouro] 	[varchar](60)	NOT NULL,
	[codcurso] 			[int] 			NOT NULL,
	[numero] 			[smallint] 		NOT NULL,
	[complemento] 		[varchar](20) 	NOT NULL,
	[bairro] 			[varchar](40) 	NOT NULL,
	[municipio] 		[varchar](60) 	NOT NULL,
	[uf] 				[char](02) 		NOT NULL,
	[cep] 				[char](08) 		NOT NULL,
	CONSTRAINT PK_ENDERECO_codend 	PRIMARY KEY (codend)
);
--
-- Criação da tabela SALARIO
--
CREATE TABLE $(SchemaName).SALARIO
(	
	[codsalario] 	[int] 			NOT NULL,
	[salarioatual] 	decimal(7,2) 	NOT NULL,
	[datapromocao] 	[date]		 	NOT NULL,
	CONSTRAINT PK_SALARIO_codsalario PRIMARY KEY (codsalario)	
);
--
-- Criação da tabela TAREFA
--
CREATE TABLE $(SchemaName).TAREFA
(
	[codtarefa] 		[int] 			NOT NULL,
	[desctarefa] 		[varchar](60) 	NOT NULL,
	CONSTRAINT PK_TAREFA_codtarefa	 	PRIMARY KEY (codtarefa)
);
--
-- Criação da tabela FERRAMENTAPROGRAMCAO
--
CREATE TABLE $(SchemaName).FERRAMENTAPROGRAMCAO
(
	[codlinguagem] 		[int] 			NOT NULL,
	[nomelinguagem]		[varchar](40) 	NOT NULL,
	[desclinguagem]		[varchar](80) 	NOT NULL,	
	[versao] 			[varchar](20) 	NOT NULL,
	[release] 			[varchar](20) 	NOT NULL	
	CONSTRAINT PK_EQUIPE_codlinguagem	 	PRIMARY KEY (codlinguagem)
);
--
-- Criação da tabela ATIVIDADE
--
CREATE TABLE $(SchemaName).ATIVIDADE
(
	[codatividade] 		[int] 			NOT NULL,
	[descatividade] 	[varchar](60) 	NOT NULL,
	[codtarefa] 		[int] 			NOT NULL,
	CONSTRAINT PK_ATIVIDADE_codatividade	 	PRIMARY KEY (codatividade),
	CONSTRAINT FK_ATIVIDADE_codtarefa 			FOREIGN KEY (codtarefa)      REFERENCES $(SchemaName).TAREFA (codtarefa)
);
GO
--
-- Criação da tabela N'$(SchemaName)'.RECURSO
--
CREATE TABLE $(SchemaName).RECURSO
(
	[numregistro] 			[int] 			NOT NULL,
	[nomefuncionario] 		[varchar](60) 	NOT NULL,
	[codcargo] 				[int] 			NOT NULL,
	[codsalario] 			[int] 			NOT NULL,
	[codend] 				[int] 			NOT NULL,
	[codtelefone] 			[int] 			NOT NULL
	/* Definição da Chave Primária (PK) da tabela curso	*/
	CONSTRAINT PK_RECURSO_numregistro 	PRIMARY KEY (numregistro)
	CONSTRAINT FK_RECURSO_codcargo 			FOREIGN KEY (codcargo) 		REFERENCES $(SchemaName).CARGO 		(codcargo),
	CONSTRAINT FK_RECURSO_codsalario 		FOREIGN KEY (codsalario) 	REFERENCES $(SchemaName).SALARIO 	(codsalario),
	CONSTRAINT FK_RECURSO_codtelefone 		FOREIGN KEY (codtelefone) 	REFERENCES $(SchemaName).TELEFONE 	(codtelefone),
	CONSTRAINT FK_RECURSO_codend 		FOREIGN KEY (codend) 			REFERENCES $(SchemaName).ENDERECO 	(codend)
);
GO
--
-- Criação da tabela STATUS
--
CREATE TABLE $(SchemaName).STATUS
(
	codstatus       	int 			not null,
	descricaostatus 	varchar(20)		not null,
	CONSTRAINT PK_STATUS_codstatus       PRIMARY KEY (codstatus)
);

--
--Criação da tabela PROJETO
--
CREATE TABLE $(SchemaName).PROJETO
(
	[codprojeto] 			[int] 			NOT NULL,
	[numregistro] 			[int] 			NOT NULL,	
	[nomeprojeto] 			[varchar](60) 	NOT NULL,
	[descricaoprojeto] 		[varchar](120) 	NOT NULL,
	[codatividade] 			[int] 			NOT NULL,
	[datainicio] 			[date] 			NOT NULL,
	[datafinal] 			[date] 			NOT NULL,
	[valorprojeto] 			decimal(11,2)	NOT NULL,
	[numhorasprevistas] 	[int] 			NOT NULL,
	[numhorasreais] 		[int] 			NULL,
	[codstatus] 			[int] 			NOT NULL,
	CONSTRAINT PK_PROJETO_codprojeto    PRIMARY KEY (codprojeto),
	CONSTRAINT FK_PROJETO_numregistro 	FOREIGN KEY (numregistro) 	REFERENCES $(SchemaName).RECURSO  	(numregistro),
	CONSTRAINT FK_PROJETO_codatividade	FOREIGN KEY (codatividade)	REFERENCES $(SchemaName).ATIVIDADE  (codatividade),
	CONSTRAINT FK_PROJETO_codstatus		FOREIGN KEY (codstatus)		REFERENCES $(SchemaName).STATUS 	(codstatus)	
);
GO
--
-- Criação da tabela RECURSOPROJETO
--
CREATE TABLE $(SchemaName).RECURSOPROJETO
(	
	[numregistro] 	[int] 		NOT NULL,
	[codprojeto] 	[int] 		NOT NULL,
	CONSTRAINT FK_RECURSOPROJETO_numregistro  FOREIGN KEY (numregistro)	REFERENCES $(SchemaName).RECURSO(numregistro),
	CONSTRAINT FK_RECURSOPROJETO_codprojeto  FOREIGN KEY (codprojeto)	REFERENCES $(SchemaName).PROJETO(codprojeto),
);

--
-- Criação da tabela EQUIPE
--
CREATE TABLE $(SchemaName).EQUIPE
(
	[codequipe] 		[int] 			NOT NULL,
	[nomeequipe] 		[varchar](40) 	NOT NULL,
	[numregistro] 		[int] 			NOT NULL,
	CONSTRAINT PK_EQUIPE_ccodequipe	 	PRIMARY KEY (codequipe),
	CONSTRAINT FK_EQUIPE_numregistro 	FOREIGN KEY (numregistro)      REFERENCES $(SchemaName).RECURSO (numregistro)
);
GO
--
-- Criação da tabela PROGRAMADORFERRAMENTA
--
CREATE TABLE $(SchemaName).PROGRAMADORFERRAMENTA
(	
	[numregistro] 	[int] 		NOT NULL,
	[codlinguagem] 	[int] 		NOT NULL,
	CONSTRAINT FK_PROGRAMADORFERRAMENTA_numregistro  	FOREIGN KEY (numregistro)	REFERENCES $(SchemaName).RECURSO(numregistro),
	CONSTRAINT FK_PROGRAMADORFERRAMENTA_codlinguagem  FOREIGN KEY (codlinguagem)	REFERENCES $(SchemaName).FERRAMENTAPROGRAMCAO(codlinguagem),
);
GO