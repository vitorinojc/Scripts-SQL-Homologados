/*
    Cursos:
    Disciplina: Banco de Dados
    Objetivo  : Criar o Banco de Dados e Tabelas para suporte ao curso de SQL
    Data      :
    SGBD      : Oracle a partir da versão 12C

    CRIAÇÃO DO DATABASE SE ELE NÃO EXISTIR
    
    No Oracle o banco de dados é criado no momento da instalação do Software, logo
    no momento da instalação o nome do banco de dados deve estar definido. 
	Para tanto, utilize as boas práticas (framework) para nomeação do banco e demais
    objetos de dados.
    
    Para esta aula, como este detalhe passou desapercebido, vou contornar o problema 
	criando uma conexão com o nome do banco de dados e vincular todos os objetos de 
	dados (tabelas, indices, etc) a esta conexão.
*/

/*
    Esta parte do Script verifica no dicionário de dados DBA_USERS que é uma View
    do Oracle se o Schema [NOME_DO_ESQUEMA] existe. Se não existir o script deverá 
	criá-lo.
    
    Observação antes de explicar o este trecho do script. No Oracle o conceito de 
	USUÁRIO E SCHEMA se confunde.
    No Oracle, os conceitos de schema e usuário estão intimamente ligados, e essa 
	relação tem raízes históricas e arquiteturais na forma como o Oracle gerencia seus 
	objetos de banco de dados.
    Explicação:
        Definição de Usuário e Schema no Oracle:

            Usuário: No Oracle, um usuário é uma conta que permite o acesso ao banco de 
			dados. Cada usuário é associado a um esquema.
            
			Schema: Um schema é uma coleção de objetos de banco de dados (como tabelas,
			views, índices, etc.) que pertencem a um usuário. No Oracle, cada usuário 
			tem seu próprio schema, e o nome do schema é o mesmo que o nome do usuário.
        Motivo Lógico para a Fusão:

            Isolamento e Segurança
            Simplicidade na Organização
            Flexibilidade
            Histórico e Compatibilidade
*/
-- Forçar que a verificação seja feita no PDB correto
ALTER SESSION SET CONTAINER = [Nome do PDB];
DECLARE
  v_schema_exists NUMBER;
  v_user_name VARCHAR2(30) := '[Nome do Usuario]';
BEGIN
  SELECT COUNT(*)
  INTO v_schema_exists
  FROM ALL_USERS
  WHERE USERNAME = v_user_name;

  IF v_schema_exists = 0 THEN
/*
   EXECUTE IMMEDIATE é uma cláusula utilizada para executar instruções SQL de 
   forma dinâmica dentro de um bloco PL/SQL 
   Neste caso quando executado, ele substituirá v_user_name por '[Nome do Usuario]'
*/
    EXECUTE IMMEDIATE 'CREATE USER ' || v_user_name || ' IDENTIFIED BY "AppUser@4591"';

    -- Definição das tablespaces e quota
    EXECUTE IMMEDIATE 'ALTER USER ' || v_user_name || ' DEFAULT TABLESPACE USERS TEMPORARY TABLESPACE TEMP';
    EXECUTE IMMEDIATE 'ALTER USER ' || v_user_name || ' QUOTA UNLIMITED ON USERS';

    -- Concessão dos privilégios
    EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE TO ' || v_user_name;
    EXECUTE IMMEDIATE 'GRANT CREATE ANY TABLE, CREATE ANY VIEW, CREATE ANY PROCEDURE, CREATE ANY SEQUENCE, CREATE ANY TRIGGER, CREATE ANY SYNONYM TO ' || v_user_name;
--  EXECUTE IMMEDIATE 'GRANT ALTER, DROP TO ' || v_user_name;
--  EXECUTE IMMEDIATE 'GRANT INSERT, UPDATE, DELETE TO ' || v_user_name;
--  EXECUTE IMMEDIATE 'GRANT SELECT ON DBA_USERS TO ' || v_user_name;
  END IF;
END;
/

--
-- Inicio do próximo lote de comandos para criação de TABELAS
--
/* 
    Esta parte do script verifica se uma tabela existe. Se sim, o código DROP(a) a tabela, caso contrário o script continua sendo executado.
    
    Este trecho é opcional se você estiver executando o script pela primeira vez
*/
DECLARE
    v_table_exists NUMBER; -- Declaração da variável v_table_exists do tipo numérico
BEGIN
    SELECT COUNT(*)        -- Verifica o número de ocorrência do nome da tabela
    INTO v_table_exists    -- Atribui o resultado à variável v_table_exists
    FROM ALL_TABLES       -- A verificação é feita na View ALL_TABLES
    WHERE TABLE_NAME = 'CURSO' AND OWNER = '[Nome do Usuario]'; -- Condição de verificação.

    IF v_table_exists > 0 THEN -- Se o valor da variável v_table_exists for maior que 0
-- EXECUTE IMMEDIATE: Usado para executar uma string de SQL dinâmica, o que é uma característica do Oracle PL/SQL.
        EXECUTE IMMEDIATE 'DROP TABLE [Nome do Usuario].CURSO';
    ELSE
        NULL;
    END IF;
END;
/

-- Conectar como [Nome do Usuario]:
-- A proxima linha força a criação das tabelas no PDB/USER corretos.
CONNECT [Nome do Usuario]/"AppUser@4591"@PDB_SGACADEMICA;

--
-- A partir daqui, o código é todo SQL/ANSI/ISO
--
-- Criação da tabela [Nome do Usuario].CURSO
--
CREATE TABLE [Nome do Usuario].CURSO
(
    CODCURSO             INT         	NOT NULL,
    SIGLACURSO           VARCHAR2(10) 	NOT NULL,
    NOMECURSO            VARCHAR2(50) 	NOT NULL,
    INTEGRALIZACAO       SMALLINT    	NOT NULL,
    AUTORIZACAO          DATE        	NOT NULL,
    RECONHECIMENTO       DATE,
    NOTARECONHECIMENTO   NUMBER(5,2) 	NOT NULL,
    /* Definição da Chave Primária (PK) da tabela CURSO */
    CONSTRAINT PK_CURSO_CODCURSO PRIMARY KEY (CODCURSO)
);

-- Criação da tabela [Nome do Usuario].VALORCURSO
CREATE TABLE [Nome do Usuario].VALORCURSO
(
    CODCURSO            INT         NOT NULL,
    SEMLETIVO           SMALLINT    NOT NULL,
    ANO                 SMALLINT    NOT NULL,
    VALOR               NUMBER(8,2) NOT NULL,
    MAJORACAO           DATE        NOT NULL,
    /* Definição da Chave Primária (PK) da tabela VALORCURSO */
    CONSTRAINT PK_VALORCURSO_CODCURSO PRIMARY KEY (CODCURSO),
    CONSTRAINT FK_VALORCURSO_CODCURSO FOREIGN KEY (CODCURSO) REFERENCES [Nome do Usuario].CURSO(CODCURSO)
);

-- Criação da tabela [Nome do Usuario].BOLSA
CREATE TABLE [Nome do Usuario].BOLSA
(
    CODBOLSA            INT         	NOT NULL,
    TIPOBOLSA           VARCHAR2(10) 	NOT NULL,
    DESCONTO            NUMBER(3,2) 	NOT NULL,
    /* Definição da Chave Primária (PK) da tabela BOLSA */
    CONSTRAINT PK_BOLSA_CODBOLSA PRIMARY KEY (CODBOLSA)
);

-- Criação da tabela [Nome do Usuario].DEPARTAMENTO
CREATE TABLE [Nome do Usuario].DEPARTAMENTO
(
    CODDEPTO            INT         	NOT NULL,
    NOMDEPTO            VARCHAR2(50) 	NOT NULL,
    CODFACULDADE        INT         	NOT NULL,
    CODCOORDENADOR      INT         	NOT NULL,
    CONSTRAINT PK_DEPARTAMENTO_CODDEPTO PRIMARY KEY (CODDEPTO)
);

-- Criação da tabela [Nome do Usuario].UNIDADE
CREATE TABLE [Nome do Usuario].UNIDADE
(
    CODUNIDADE          INT         	NOT NULL,
    NOMEUNIDADE         VARCHAR2(15) 	NOT NULL,
    CONSTRAINT PK_UNIDADE_CODUNIDADE PRIMARY KEY (CODUNIDADE)
);

-- Criação da tabela [Nome do Usuario].FACULDADE
CREATE TABLE [Nome do Usuario].FACULDADE
(
    CODFACULDADE        INT         	NOT NULL,
	SIGLAFACULDADE      VARCHAR2(03)	NOT NULL,
    NOMEFACULDADE       VARCHAR2(50) 	NOT NULL,
    CODUNIDADE          INT         	NOT NULL,
    ENDERECO            VARCHAR2(60) 	NOT NULL,
    CONSTRAINT PK_FACULDADE_CODFACULDADE 	PRIMARY KEY (CODFACULDADE),
    CONSTRAINT FK_FACULDADE_CODUNIDADE 		FOREIGN KEY (CODUNIDADE) REFERENCES [Nome do Usuario].UNIDADE (CODUNIDADE)
);

-- Criação da tabela [Nome do Usuario].TITULACAO
CREATE TABLE [Nome do Usuario].TITULACAO
(
    CODTITULACAO        INT         	NOT NULL,
    TITULACAO           VARCHAR2(30) 	NOT NULL,
    CONSTRAINT PK_TITULACAO_CODTITULACAO PRIMARY KEY (CODTITULACAO)
);

-- Criação da tabela [Nome do Usuario].PROFESSOR
CREATE TABLE [Nome do Usuario].PROFESSOR
(
    CODPROFESSOR        INT         	NOT NULL,
    NOMEPROF            VARCHAR2(40) 	NOT NULL,
    DATNASC             DATE        	NOT NULL,
    CODGENERO           INT         	NOT NULL,
    DATADMISSAO         DATE        	NOT NULL,
    CODTITULACAO        INT         	NOT NULL,
    CODDEPTO            INT         	NOT NULL,
--  CODREGIME	        INT             NOT NULL,
    CONSTRAINT PK_PROFESSOR_CODPROFESSOR 	PRIMARY KEY (CODPROFESSOR),
    CONSTRAINT FK_PROFESSOR_CODDEPTO 		FOREIGN KEY (CODDEPTO) REFERENCES [Nome do Usuario].DEPARTAMENTO (CODDEPTO),
    CONSTRAINT FK_PROFESSOR_CODTITULACAO 	FOREIGN KEY (CODTITULACAO) REFERENCES [Nome do Usuario].TITULACAO (CODTITULACAO)
--  CONSTRAINT FK_PROFESSOR_CODREGIME 	    FOREIGN KEY (CODREGIME) REFERENCES [Nome do Usuario].REGIMETRABALHO (CODREGIME)

);

-- Criação da tabela [Nome do Usuario].REGIMETRABALHO
CREATE TABLE [Nome do Usuario].REGIMETRABALHO
(
    CODREGIME           INT         	NOT NULL,
    REGIME              VARCHAR2(15) 	NOT NULL,
    QTDEHORA            INT         	NOT NULL,
    CONSTRAINT PK_REGIMETRABALHO_CODREGIME PRIMARY KEY (CODREGIME)
);

--
-- Criação da tabela TIPOCURSO
--
CREATE TABLE [Nome do Usuario].TIPOCURSO
(
    CODTIPOCURSO       NUMBER(10)   NOT NULL,
    TIPOCURSO          VARCHAR2(32) NOT NULL,
    CONSTRAINT PK_TIPOCURSO_CODTIPOCURSO PRIMARY KEY (CODTIPOCURSO)
);

--
-- Criação da tabela PAGAMENTO
--
CREATE TABLE [Nome do Usuario].PAGAMENTO
(
    CODPAGAMENTO       NUMBER(10)   NOT NULL,
    CODTIPOCURSO       NUMBER(10)   NOT NULL,
    CODTITULACAO       NUMBER(10)   NOT NULL,
    VALORHORAULA       NUMBER(6,2)  NOT NULL,
    CONSTRAINT PK_PAGAMENTO_CODPAGAMENTO PRIMARY KEY (CODPAGAMENTO),
    CONSTRAINT FK_PAGAMENTO_TIPOCURSO 	 FOREIGN KEY (CODTIPOCURSO) REFERENCES [Nome do Usuario].TIPOCURSO(CODTIPOCURSO),
    CONSTRAINT FK_PAGAMENTO_TITULACAO 	 FOREIGN KEY (CODTITULACAO) REFERENCES [Nome do Usuario].TITULACAO(CODTITULACAO)
);

--
-- Criação da tabela DISCIPLINA
--
CREATE TABLE [Nome do Usuario].DISCIPLINA
(
    CODDISCIPLINA      NUMBER(10)   NOT NULL,
    CHAVEDISCIPLINA    VARCHAR2(17) NOT NULL,
    CODCURSO           NUMBER(10)   NOT NULL,
    CODDEPTO    	   NUMBER(10)   		NOT NULL,
    NOMEDISCIPLINA     VARCHAR2(80) NOT NULL,
    SERIECURSO         NUMBER(3)    NOT NULL,
    CONSTRAINT PK_DISCIPLINA_CODDISCIPLINA PRIMARY KEY (CODDISCIPLINA),
    CONSTRAINT FK_DISCIPLINA_CURSO 		   FOREIGN KEY (CODCURSO) REFERENCES [Nome do Usuario].CURSO(CODCURSO),
    CONSTRAINT FK_DISCIPLINA_CODDEPTO 	   FOREIGN KEY (CODDEPTO) REFERENCES [Nome do Usuario].DEPARTAMENTO(CODDEPTO)
);

--
-- Criação da tabela MATRICULA
--
CREATE TABLE [Nome do Usuario].MATRICULA
(
    CHAVEMATRICULA     CHAR(15)    	NOT NULL,
    CODMATRICULA       CHAR(11)    	NOT NULL,
    RA                 NUMBER(10)   NOT NULL,
    CODCURSO           NUMBER(10)   NOT NULL,
    SERIE              NUMBER(3)    NOT NULL,
    CODTURNO           NUMBER(3)    NOT NULL,
    CODUNIDADE         NUMBER(10)   NOT NULL,
    UNIDADE            VARCHAR2(10) NOT NULL,
    CODTURMA           CHAR(7)     	NOT NULL,
    SIGLATURNO         CHAR(2)     	NOT NULL,
    TIPOCURSO          VARCHAR2(12) NOT NULL,
    DATAMATRICULA      DATE        	NOT NULL,
    CODDISCIPLINA      NUMBER(10)   NOT NULL,
    ACRONDISCIPLINA    VARCHAR2(17) NOT NULL,
    SITUACAO           VARCHAR2(11) NOT NULL,
    CONSTRAINT PK_MATRICULA_CHAVEMATRICULA 	PRIMARY KEY (CHAVEMATRICULA),
    CONSTRAINT FK_MATRICULA_CURSO 			FOREIGN KEY (CODCURSO) REFERENCES [Nome do Usuario].CURSO(CODCURSO),
    CONSTRAINT FK_MATRICULA_DISCIPLINA 		FOREIGN KEY (CODDISCIPLINA) REFERENCES [Nome do Usuario].DISCIPLINA(CODDISCIPLINA),
    CONSTRAINT FK_MATRICULA_UNIDADE 		FOREIGN KEY (CODUNIDADE) REFERENCES [Nome do Usuario].UNIDADE(CODUNIDADE)
);

--
-- Criação da tabela GENERO
--
CREATE TABLE [Nome do Usuario].GENERO
(
    CODGENER0          NUMBER(5)    NOT NULL,
    GENERO             VARCHAR2(70) NOT NULL,
    CONSTRAINT PK_GENERO_CODGENERO PRIMARY KEY (CODGENER0)
);

--
-- Criação da tabela ESTADOCIVIL
--
CREATE TABLE [Nome do Usuario].ESTADOCIVIL
(
    CODESTADOCIVIL     NUMBER(5)    NOT NULL,
    ESTADOCIVIL        VARCHAR2(10) NOT NULL,
    CONSTRAINT PK_ESTADOCIVIL_CODESTADOCIVIL PRIMARY KEY (CODESTADOCIVIL)
);

--
-- Criação da tabela ALUNO
--
CREATE TABLE [Nome do Usuario].ALUNO
(
    RA                 NUMBER(10)   	NOT NULL,
    NOMEALUNO          VARCHAR2(100) 	NOT NULL,
    CODCURSO           NUMBER(10)   	NOT NULL,
    SEXO               NUMBER(5)    	NOT NULL,
    ESTADOCIVIL        NUMBER(5)    	NOT NULL,
    IDADE              NUMBER(3)    	NOT NULL,
    LOGRADOURO         VARCHAR2(16),
    ENDERECO           VARCHAR2(100),
    NUMERO             NUMBER(5),
    COMPLEMENTO        VARCHAR2(100),
    BAIRRO             VARCHAR2(60),
    CIDADE             VARCHAR2(40),
    UF                 VARCHAR2(3),
    REGIAO             VARCHAR2(16),
    PAIS               CHAR(2),
    CEP                CHAR(8),
    EMAIL              VARCHAR2(60),
    TELEFONE           VARCHAR2(20),
    SITUACAO           VARCHAR2(11) 	NOT NULL,
    CONSTRAINT PK_ALUNO_RA 		PRIMARY KEY (RA),
    CONSTRAINT FK_ALUNO_CURSO 	FOREIGN KEY (CODCURSO) REFERENCES [Nome do Usuario].CURSO(CODCURSO),
    CONSTRAINT FK_ALUNO_SEXO 	FOREIGN KEY (SEXO) REFERENCES [Nome do Usuario].GENERO(CODGENER0)
);

--
-- Criação da tabela BOLSISTA
--
CREATE TABLE [Nome do Usuario].BOLSISTA
(
    RA                 NUMBER(10)   NOT NULL,
    CODCURSO           NUMBER(10)   NOT NULL,
    CODBOLSA           NUMBER(10)   NOT NULL,
    CONSTRAINT PK_BOLSISTA_RA PRIMARY KEY (RA),
    CONSTRAINT FK_BOLSISTA_CURSO FOREIGN KEY (CODCURSO) REFERENCES [Nome do Usuario].CURSO(CODCURSO),
    CONSTRAINT FK_BOLSISTA_BOLSA FOREIGN KEY (CODBOLSA) REFERENCES [Nome do Usuario].BOLSA(CODBOLSA)
);

--
-- Criação da tabela BOLETIM
--
CREATE TABLE [Nome do Usuario].BOLETIM
(
    CHAVEMATRICULA     CHAR(15)    	NOT NULL,
    CODMATRICULA       CHAR(11)    	NOT NULL,
    RA                 NUMBER(10)   NOT NULL,
    CODCURSO           NUMBER(10)   NOT NULL,
    SERIE              NUMBER(3)    NOT NULL,
    CODDISCIPLINA      NUMBER(10)   NOT NULL,
    SIGLADISCIPLINA    VARCHAR2(17) NOT NULL,
    NOTAN1             NUMBER(5,2),
    NOTAN2             NUMBER(5,2),
    NOTAAPS            NUMBER(5,2),
    CONSTRAINT PK_BOLETIM_CODMATRICULA  PRIMARY KEY (CODMATRICULA),    
	CONSTRAINT FK_BOLETIM_CURSO 		FOREIGN KEY (CODCURSO) 		REFERENCES [Nome do Usuario].CURSO(CODCURSO),
    CONSTRAINT FK_BOLETIM_DISCIPLINA 	FOREIGN KEY (CODDISCIPLINA)	REFERENCES [Nome do Usuario].DISCIPLINA(CODDISCIPLINA)
);

--
-- Criação da tabela GRADE
--
CREATE TABLE [Nome do Usuario].GRADE
(
    CODMATRICULA       CHAR(11)    	NOT NULL,
    CHAVEMATRICULA     CHAR(15)    	NOT NULL,
    UNIDADE            VARCHAR2(10) NOT NULL,
    CODCOORDENADOR     NUMBER(10)   NOT NULL,
    SIGLACURSO         CHAR(6)     	NOT NULL,
    CODCURSO           CHAR(3)     	NOT NULL,
    SERIE              NUMBER(3)    NOT NULL,
    CODDISCIPLINA      NUMBER(10)   NOT NULL,
    ANOAGENDA          NUMBER(4)    NOT NULL,
    SEMLETIVO          NUMBER(2)    NOT NULL,
    SIGLADISCIPLINA    VARCHAR2(18) NOT NULL,
    CODTURMA           CHAR(7)     	NOT NULL,
    SIGLATURNO         CHAR(2)     	NOT NULL,
    HORARIO            CHAR(12)    	NOT NULL,
    DIASSEMANA         VARCHAR2(13) NOT NULL,
    CODPROFESSOR       NUMBER(10)   NOT NULL,
    CODTITULACAO       NUMBER(10)   NOT NULL,
    CONSTRAINT PK_GRADE_CHAVEMATRICULA  PRIMARY KEY (CHAVEMATRICULA),
    CONSTRAINT FK_GRADE_COORDENADOR 	FOREIGN KEY (CODCOORDENADOR) 	REFERENCES [Nome do Usuario].PROFESSOR(CODPROFESSOR),
    CONSTRAINT FK_GRADE_DISCIPLINA 		FOREIGN KEY (CODDISCIPLINA) 	REFERENCES [Nome do Usuario].DISCIPLINA(CODDISCIPLINA),
    CONSTRAINT FK_GRADE_PROFESSOR 		FOREIGN KEY (CODPROFESSOR) 		REFERENCES [Nome do Usuario].PROFESSOR(CODPROFESSOR),
    CONSTRAINT FK_GRADE_TITULACAO 		FOREIGN KEY (CODTITULACAO) 		REFERENCES [Nome do Usuario].TITULACAO(CODTITULACAO)
);