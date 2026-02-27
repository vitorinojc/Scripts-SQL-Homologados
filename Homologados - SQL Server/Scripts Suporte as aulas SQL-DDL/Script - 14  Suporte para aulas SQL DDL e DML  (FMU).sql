/* Centro Universitário FMU
-- CURSOS:
-- SUPERIOR DE TECNOLOGIA EM ANÁLISE E DESENVOLVIMENTO DE SISTEMAS
-- SUPERIOR DE TECNOLOGIA EM GESTÃO DA TECNOLOGIA DA INFORMAÇÃO
-- BACHARELADO EM SISTEMAS DE INFORMAÇÃO
-- BACHARELADO EM CIÊNCIAS DA COMPUTAÇÃO
-- DISCIPLINA:- Banco de Dados / Banco de Dados I
-- Scripts utilizados nas aulas de SQL: DDL e DML
-- Segundo Semestre 2021
--
-- CRIAÇÃO DO DATABASE SE ELE NÃO EXISTIR 
*/
--
-- Execício-01
--
IF NOT EXISTS 
   (
--	Esta parte do Script verifica nos objetos do dicionário de dados que
--	se encontram no master.dbo chamado de sysdatabases se existe
-- 	Banco de Dados com o nome definido da cláusula WHERE
-- 	Se sim ele executa as instruções logo abaixo da instrução CREATE DATABASE.     
	 SELECT name 
	 FROM master.dbo.sysdatabases 
     WHERE name = 'SuporteAulaSQL'
    )
CREATE DATABASE SuporteAulaSQL
GO
--
-- CRIAÇÃO DO SCHEMA
-- Dar foco para o DATABASE que queremos criar o SCHEMA
USE SuporteAulaSQL;
-- O comando GO é usado para agrupar comandos SQL em lotes que são enviados juntos ao servidor 
GO
--
-- Inicio do próximo lote de comandos
--
IF NOT EXISTS
	(
--	Esta parte do Script verifica nos objetos do dicionário de dados que
--	se encontram no sys.schemas se existe o SCHEMA com o nome definido da cláusula WHERE
-- 	Se sim ele executa as instruções logo abaixo da instrução CREATE SCHEMA.
	  SELECT SCHEMA_ID 
	  FROM sys.schemas 
	  WHERE [name] = 'grp01'
	)
EXEC('CREATE SCHEMA grp01')
GO
USE SuporteAulaSQL;
GO
--
-- Exemplo de criação de tabelas
-- A sintaxe para criação de uma tabela é sempre: 
-- CREATE TABLE [Nome do SCHEMA]. [Nome da Tabela]
-- Perceba que precisamos declarar qual SCHEMA a tabela estará vinculada
-- No nosso exemplo estamos utilizando o SCHEMA grp01
-- Note que, para melhorar a legibilidade no Script, utilizamos a técnica de 
-- endentacao
-- Veja, também, que ao final de cada linha, exceto na linha de definição da 
-- PK_CURSO_codcurso, deve ser aposto a virgula ","
-- Um último detalhe é que todo bloco de instrução SQL deve ser finalizado com
-- ponto e vírgula ";"
--
-- Exercício - 03
--
CREATE TABLE grp01.CURSO
(
	codcurso			int			not null,
	siglacurso      	varchar(10) not null,
	nomecurso			varchar(60)	not null,
	integralizacao		smallint	not null,
	autorizacao			date		not null,
	reconhecimento		date				,
	notareconhecimento  smallint,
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
-- Exercício - 04
--
CREATE TABLE grp01.DEPARTAMENTO
(
	coddepto			int			not null,
	nomedepto			varchar(50)	not null,
	codfaculdade		int			not null,
	codcoordenador		int			not null
	CONSTRAINT PK_DEPARTAMENTO_coddepto PRIMARY KEY (coddepto)
);
-- Note que neste exemplo estamos definindo, tanto a PK quanto a FK
--
-- Exercício - 05
--
CREATE TABLE grp01.ALUNO
(
	ra       	bigint 			not null,
	nomealuno 	varchar(100) 	not null,
	codcurso  	char(03) 		not null,
	sexo      	smallint 		not null,
	estadocivil char(05) 		not null,
	datanasc 	date 			not null,
	logradouro 	varchar(16),
	endereco 	varchar(100),
	numero 		smallint,
	complemento varchar(100),
	bairro 		varchar(60),
	cidade 		varchar(40),
	uf 			char(02),
	regiao 		varchar(16),
	pais 		char (02),
	cep 		char(08),
	email 		varchar(60),
	telefone 	varchar(20),
	status 		smallint 		not null,
-- Definição da Chave Primária    (PK) da tabela ALUNO
-- Definição da Chave Estrangeira (FK) da tabela ALUNO	
	CONSTRAINT PK_ALUNO_ra 			PRIMARY KEY (ra),
	CONSTRAINT FK_ALUNO_codcurso 	FOREIGN KEY (codcurso) REFERENCES grp01.CURSO (codcurso)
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
--Observe que na criação desta TABELA estamos definindo a PK e outra duas FK
--
-- Exercício - 06
--
CREATE TABLE grp01.DISCIPLINA
(
	coddisciplina	int			not null,
	chavedisciplina char(20) 	not null,
	coddepto		int			not null,
	codcurso		int			not null,
	nomedisciplina	varchar(80)	not null,
	seriecurso      smallint    not null,
	CONSTRAINT PK_DISCIPLINA_coddisciplina 	PRIMARY KEY (coddisciplina),
	CONSTRAINT FK_DISCIPLINA_codcurso 		FOREIGN KEY (codcurso) REFERENCES grp01.CURSO(codcurso),
	CONSTRAINT FK_DISCIPLINA_coddepto 		FOREIGN KEY (coddepto) REFERENCES grp01.DEPARTAMENTO(coddepto)
);
--
-- Exercício - 07
--
CREATE TABLE grp01.BOLETIM
(
	radis			char(10)	not null,
	ra				int  		not null,
	coddisciplina	char(03)	not null,
	semestre		smallint	not null,
	notan1			decimal(5,2),
	notan2			decimal(5,2),
	notaaps			decimal(5,2),
	CONSTRAINT PK_BOLETIM_radis PRIMARY KEY (radis),
	CONSTRAINT FK_BOLETIM_ra 			FOREIGN KEY (ra) 			REFERENCES grp01.ALUNO (ra),	
	CONSTRAINT FK_BOLETIM_coddisciplina FOREIGN KEY (coddisciplina) REFERENCES grp01.DISCIPLINA (coddisciplina),
);
--
-- Exercício - 08
--
CREATE TABLE grp01.GENERO
(	
	codgenero		int	not null,	
	genero			varchar(070)	not null,
	descricao		varchar(200),
	CONSTRAINT PK_GENERO_codgenero PRIMARY KEY (codgenero)
);
--
-- Exercício - 09
--
CREATE TABLE grp01.ESTADOCIVIL
(	
	codecivil		smallint	not null,	
	estadocivil		varchar(10)	not null,
	CONSTRAINT PK_GENERO_codecivil PRIMARY KEY (codecivil)
);
-- Scrip para alteração de itens de uma TABELA
-- O comando SQL utilizado para este fim é: ALTER
-- Sintaxe: ALTER TABLE [schema].ALUNO ADD UF CHAR(2)
-- Perceba que é necessário declarar qual SCHEMA a Tabela alvo da alteração pertence
-- Note, também um dos complementos do comando ALTER que é o ADD
-- ADD, significa adicionar uma nova coluna (UF) à tabela ALUNO
-- No exemplo abaixo, note a sintaxe para alterar o DOMINIO da coluna sexo.
--
-- 
--
ALTER TABLE grp01.ALUNO ALTER COLUMN sexo smallint not null;
--
--Nos exemplos abaixo, estamos excluindo (DROP)a coluna idade e
--estamos adicionando (ADD) as colunas datanasc e radis
--
ALTER TABLE grp01.ALUNO DROP COLUMN idade;

ALTER TABLE grp01.ALUNO ADD datanasc DATE not null;

ALTER TABLE grp01.BOLETIM ADD radis char(10) not null;

--
--Nos exemplos abaixo, estamos excluido (DROP)uma chave primária PK_BOLETIM_ra e
--adicionando (ADD)outra PK_ALUNO_radis
--
ALTER TABLE grp01.BOLETIM DROP CONSTRAINT PK_BOLETIM_ra;
ALTER TABLE grp01.BOLETIM ADD CONSTRAINT  PK_ALUNO_radis PRIMARY KEY (radis);

--
--COMANDOS PARA MODIFICAR O CONTEÚDO DE BANCO DE DADOS:
--INSERT; DELETE; UPDATE
--Veremos primeiramente o INSERT
/* É UTILIZADO PARA ADICIONAR UMA LINHA A UMA TABELA
Regras:
       É necessário especificar o nome da TABELA e a lista de valores para a LINHA;
       Os valores deverão estar na mesma ordem das COLUNAS da TABELA.
	   A sintaxe esta declarada nas linhas abaixo
*/
--
USE SuporteAulaSQL     -- Aqui estamos dando foco ao Banco de Dados alvo
SET LANGUAGE ENGLISH;  -- Estamos alterando os parametros globais por conta
                       -- do formato da data
INSERT INTO grp01.CURSO (nomecurso, codcurso, integralizacao, autorizacao, reconhecimento)
/* Deve-se ter o cuidado com o caractere que envolve os valores das colunas
-- neste caso "'".
-- Recomenda-se, quando estiver escrevendo escrevendo os scripts ou importando dados
-- de outras aplicações, como o Excel, -- utilize sempre um editor de texto que 
-- suporte caracteres UNICODE */
VALUES
('121','CST em Análise e Desenvolvimento de Sistemas','6','02/01/2009','07/21/2011'),
('126','CST em Banco de Dados','6','02/01/2010','07/20/2012');
--
--
--
USE SuporteAulaSQL
INSERT INTO grp01.DEPARTAMENTO (coddepto, nomedepto, codfaculdade, codcoordenador)
VALUES 
('211','matemática','311','411'),
('212','sistemas da informação','312','412');
--
--Neste exemplo de utilização da instrução INSERT, criaremos uma TABELA vazia e
--importaremos um conjunto de dados de outras tabelas
--Estamos antecipando o conceito de JUNÇÕES DE TABELAS utilizando apenas as cláusulas
--WHERE
--1)Dando foco ao banco de dados alvo
USE SuporteAulaSQL
--2)CRIANDO uma TABELA vazia
CREATE TABLE grp01.HISTORICO0219
(	ra              char(07) 		not null,
	nomealuno 		varchar (70) 	not null,
	nomedisciplina 	varchar(70) 	not null,
	mediabimestral 	decimal(5,2) 	not null, );
--3)Preparando para inserir os dados
INSERT INTO grp01.HISTORICO0219 (ra, nomealuno, nomedisciplina, mediabimestral)
--4) Selecionando dados das tabelas ALUNO, BOLETIM, CURSO e DISCIPLINA
SELECT 		A.ra, A.nomealuno, D.nomedisciplina, (0.30*B.notaavcont + 0.70*B.notaprvreg)
FROM 		grp01.ALUNO A, grp01.BOLETIM B, grp01.CURSO C, grp01.DISCIPLINA D
WHERE 		(B.ra = A.ra)  AND (B.coddisciplina = D.coddisciplina) AND (A.codcurso = 				C.codcurso)  AND A.codcurso =‘120’
ORDER BY 	D.nomedisciplina;
--
--
--
/* Veremos agora a instrução DELETE
   PERMITE A EXCLUSÃO DE UMA LINHA EM UMA TABELA:
   Regras:
			Permite exclusão de LINHAS de uma TABELA por vez. Porém a deleção 
			pode se propagar para outras tabelas desde que uma ação que trate 
			NTEGRIDADE REFERENCIAL seja disparada.
			Exige a cláusula WHERE.
*/
--
USE SuporteAulaSQL
DELETE FROM grp01.ALUNO
WHERE ra = '001359'; -- É necessário cuidado, vez que o SQL-Server não pergunta
                     -- se você tem certeza da acão.
					 -- Sem a condição para DELEÇÃO o SQL-Server excluirá todas as
					 -- linhas da TABELA

DELETE FROM grp01.PROFESSOR
WHERE codprof = '100';
--
--
--
/* Neste exemplo, estamos utilizando o conceito de SUBQUERIE para excluir um
   grupo de linhas que obedeçam os critédries estabelecidos nesta subquerie.
   */
USE SuporteAulaSQL
DELETE FROM grp01.BOLETIM
WHERE ra IN                           -- OPERADOR da Teoria dos Conjuntos
                                      -- Inicio da SUBQUERIE
			(
				SELECT ra
				FROM   grp01. ALUNO
				WHERE  codcurso='123'
			);
--
--
--
/* Veremos agora a instrução UPDATE
   PERMITE MODIFICAR VALORES DE UMA OU MAIS LINHAS EM UMA TABELA
   Regras:
		Exige a cláusula WHERE;
		Atualização em uma CHAVE PRIMÁRIA pode se propagar para uma 
		CHAVE ESTRANGEIRA em outra TABELA se tiver sido estabelecido 
		regras de Integridade Referencial 
		
	SINTAXE
		UPDATE	 nome-da-tabela
		SET 		nome-da-coluna1 = valor1, nome-da-coluna2 = valor2,...,nome-colunan = valorn
		WHERE  	CONDIÇÃO
*/
USE SuporteAulaSQL
UPDATE 	grp01.BOLETIM
SET		notaprvreg = 10.0 -- Cuidade com o separador decimal
WHERE  	ra='11022' AND coddisciplina='504';
--
--
--
USE SuporteAulaSQL
UPDATE 	grp01.BOLETIM
SET		notaprvreg = notaprvreg + 3.25 -- Perceba que é possível utilizar
                                       -- Expressões matemáticas
WHERE  	ra='11022' AND coddisciplina='799';
/* 	VIEWs
	Na terminologia SQL, VIEW é uma tabela simples derivada de outras tabelas. 
	Estas outraS tabelas podem ser objetos do Banco de Dados ou outras VIEWS.
	Uma VIEW não – necessariamente - existe na forma física;
	Ela é considerada uma TABELA VIRTUAL;
	É passível de atualização;
	--------------------------------------------------------------------------
	No exemplo abaixo, estamos - uma vez mais -, utilizando o conceito de SUBQUERIES
	assim como o conceito de JUNÇÕES INTERNAS onde se utiliza a cláusula WHERE.
*/
CREATE VIEW	grp01.vwHISTORICO
AS	SELECT	A.ra AS “Registro do Aluno”, 
			A.nomealuno AS “Nome do Aluno”, 
			D.nomedisciplina AS Nome da Disciplina”, 
			B.notaavcont, B.notaprvreg AS “Média Final”
FROM		grp01. ALUNO AS  A, grp01. BOLETIM  AS  B, grp01. CURSO  AS  C, 				grp01. DISCIPLINA  AS  D
WHERE	   (B. ra=A.ra) AND (B.coddisciplina=D.coddisciplina) AND 
           (A.codcurso=C.codcurso) AND 
		    C.codcurso ='120' AND a.ra='610491';
/* No próximo exemplo veremos como criar uma VIEW a partir de uma outra VIEW 
   existente
*/
CREATE VIEW		grp01.[Historico Segundo Semestre]
AS SELECT 		H.[Registro do Aluno], H.[Nome do aluno], H.[Nome da Disciplina], H.[Média Final]
FROM 			grp01.vwHISTORICO AS H -- VIEW já existente no Banco de Dados
WHERE 			H.[Média Final]>=7.0;

/* No próximo exemplo veremos como excluir (DROPAR) uma VIEW 
   Tenha a atenção para o nome da VIEW
   Muito cuidado ao empregar a cláusula DROP. Trata-se de ação irreversível.
*/
DROP VIEW grp01.[Historico Segundo Semestre]

--
-- Final do bloco de instruções DDL do SQL Server
--
