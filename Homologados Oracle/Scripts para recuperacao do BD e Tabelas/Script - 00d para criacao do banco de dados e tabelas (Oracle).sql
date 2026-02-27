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

-- Bloco principal
DECLARE
    v_schema_exists NUMBER;
    v_table_exists  NUMBER;
    v_user_name     VARCHAR2(30) := 'NOVOUSUARIO'; -- Substitua pelo nome do usuário
    v_user_password VARCHAR2(30) := 'AppUser@4591'; -- Substitua pela senha do usuário
    v_pdb_name      VARCHAR2(30) := 'NOVOPDB'; -- Substitua pelo nome do PDB
BEGIN
    -- Habilitar o output para depuração
    DBMS_OUTPUT.ENABLE;

    -- Forçar que a verificação seja feita no PDB correto
	/* A frase EXECUTE IMMEDIATE é uma exclusidade do PL/SQL. Ela é utilizada para
	   executar SQL dinâmica.
	   É frequentemente usado em situações onde a estrutura da consulta precisa ser 
	   determinada dinamicamente, como ao construir scripts que interagem com tabelas 
	   ou colunas cujo nome só é conhecido em tempo de execução.
	   
	   Note que o que vem após EXECUTE IMMEDIATE é uma sentença SQL dinâmica
	   'ALTER SESSION SET CONTAINER = ' || v_pdb_name;, onde:
	    ALTER SESSION SET CONTAINER é um sentença SQL/DDL,
		|| é um operador de concatenação e
		v_pdb_name é a variável que contem o nome do PDB
		
		Perceba que nesta versão do Script a frase EXECUTE IMMEDIATE será utilizada em
		todo o corpo do Script.
	*/	
    EXECUTE IMMEDIATE 'ALTER SESSION SET CONTAINER = ' || v_pdb_name;

    -- Verifica se o usuário/schema já existe
    BEGIN
        SELECT COUNT(*)
        INTO v_schema_exists
        FROM ALL_USERS
        WHERE USERNAME = v_user_name;

        DBMS_OUTPUT.PUT_LINE('Verificando se o usuário existe...');
        DBMS_OUTPUT.PUT_LINE('v_schema_exists = ' || v_schema_exists);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao verificar a existência do usuário: ' || SQLERRM);
            v_schema_exists := 0; -- Se houver erro, assume que o usuário não existe
    END;

    -- Se o usuário não existir, cria o usuário e concede privilégios
    IF v_schema_exists = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Usuário não existe. Criando usuário...');
        BEGIN
            EXECUTE IMMEDIATE 'CREATE USER ' || v_user_name || ' IDENTIFIED BY "' || v_user_password || '"';
            EXECUTE IMMEDIATE 'ALTER USER ' || v_user_name || ' DEFAULT TABLESPACE USERS TEMPORARY TABLESPACE TEMP';
            EXECUTE IMMEDIATE 'ALTER USER ' || v_user_name || ' QUOTA UNLIMITED ON USERS';
            EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE TO ' || v_user_name;
            EXECUTE IMMEDIATE 'GRANT CREATE ANY TABLE, CREATE ANY VIEW, CREATE ANY PROCEDURE, CREATE ANY SEQUENCE, CREATE ANY TRIGGER, CREATE ANY SYNONYM TO ' || v_user_name;
            DBMS_OUTPUT.PUT_LINE('Usuário criado com sucesso.');
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Erro ao criar o usuário: ' || SQLERRM);
                RAISE; -- Re-lança a exceção para interromper a execução
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE('Usuário já existe. Prosseguindo para a verificação da tabela CURSO...');
    END IF;

    -- Verifica se a tabela CURSO existe e a remove se necessário
    BEGIN
        SELECT COUNT(*)
        INTO v_table_exists
        FROM ALL_TABLES
        WHERE TABLE_NAME = 'CURSO' AND OWNER = v_user_name;

        DBMS_OUTPUT.PUT_LINE('Verificando se a tabela CURSO existe...');
        DBMS_OUTPUT.PUT_LINE('v_table_exists = ' || v_table_exists);

        IF v_table_exists > 0 THEN
            DBMS_OUTPUT.PUT_LINE('Tabela CURSO existe. Removendo tabela...');
            EXECUTE IMMEDIATE 'DROP TABLE ' || v_user_name || '.CURSO';
            DBMS_OUTPUT.PUT_LINE('Tabela CURSO removida com sucesso.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Tabela CURSO não existe. Prosseguindo para a criação das tabelas...');
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao verificar/remover a tabela CURSO: ' || SQLERRM);
    END;

    --
    -- A partir daqui, o código é todo SQL/ANSI/ISO
    --

    -- Criação da tabela CURSO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.CURSO
        (
            CODCURSO             NUMBER(10)   NOT NULL,
            SIGLACURSO           VARCHAR2(10) NOT NULL,
            NOMECURSO            VARCHAR2(50) NOT NULL,
            INTEGRALIZACAO       NUMBER(5)    NOT NULL,
            AUTORIZACAO          DATE         NOT NULL,
            RECONHECIMENTO       DATE,
            NOTAREC              NUMBER(5,2)  NOT NULL,
            CONSTRAINT PK_CURSO_CODCURSO PRIMARY KEY (CODCURSO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela CURSO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela CURSO: ' || SQLERRM);
    END;

    -- Criação da tabela VALORCURSO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.VALORCURSO
        (
            CODCURSO             NUMBER(10)   NOT NULL,
            SEMLETIVO            NUMBER(5)    NOT NULL,
            ANO                  NUMBER(5)    NOT NULL,
            VALOR                NUMBER(8,2)  NOT NULL,
            MAJORACAO            DATE         NOT NULL,
            CONSTRAINT PK_VALORCURSO_CODCURSO PRIMARY KEY (CODCURSO),
            CONSTRAINT FK_VALORCURSO_CODCURSO FOREIGN KEY (CODCURSO) REFERENCES ' || v_user_name || '.CURSO(CODCURSO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela VALORCURSO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela VALORCURSO: ' || SQLERRM);
    END;

    -- Criação da tabela BOLSA
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.BOLSA
        (
            CODBOLSA            NUMBER(10)   NOT NULL,
            TIPOBOLSA           VARCHAR2(10) NOT NULL,
            DESCONTO            NUMBER(3,2)  NOT NULL,
            CONSTRAINT PK_BOLSA_CODBOLSA PRIMARY KEY (CODBOLSA)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela BOLSA criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela BOLSA: ' || SQLERRM);
    END;

    -- Criação da tabela DEPARTAMENTO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.DEPARTAMENTO
        (
            CODDEPTO            NUMBER(10)   NOT NULL,
            NOMDEPTO            VARCHAR2(50) NOT NULL,
            CODFACULDADE        NUMBER(10)   NOT NULL,
            CODCOORDENADOR      NUMBER(10)   NOT NULL,
            CONSTRAINT PK_DEPARTAMENTO_CODDEPTO PRIMARY KEY (CODDEPTO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela DEPARTAMENTO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela DEPARTAMENTO: ' || SQLERRM);
    END;

    -- Criação da tabela UNIDADE
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.UNIDADE
        (
            CODUNIDADE          NUMBER(10)   NOT NULL,
            NOMEUNIDADE         VARCHAR2(15) NOT NULL,
            CONSTRAINT PK_UNIDADE_CODUNIDADE PRIMARY KEY (CODUNIDADE)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela UNIDADE criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela UNIDADE: ' || SQLERRM);
    END;

    -- Criação da tabela FACULDADE
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.FACULDADE
        (
            CODFACULDADE        NUMBER(10)   NOT NULL,
            SIGLAFACULDADE      VARCHAR2(04) NOT NULL,
            NOMEFACULDADE       VARCHAR2(60) NOT NULL,
            CODUNIDADE          NUMBER(10)   NOT NULL,
            ENDERECO            VARCHAR2(80) NOT NULL,
            CONSTRAINT PK_FACULDADE_CODFACULDADE PRIMARY KEY (CODFACULDADE),
            CONSTRAINT FK_FACULDADE_CODUNIDADE   FOREIGN KEY (CODUNIDADE) REFERENCES ' || v_user_name || '.UNIDADE (CODUNIDADE)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela FACULDADE criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela FACULDADE: ' || SQLERRM);
    END;

    -- Criação da tabela TITULACAO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.TITULACAO
        (
            CODTITULACAO        NUMBER(10)   NOT NULL,
            TITULACAO           VARCHAR2(30) NOT NULL,
            CONSTRAINT PK_TITULACAO_CODTITULACAO PRIMARY KEY (CODTITULACAO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela TITULACAO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela TITULACAO: ' || SQLERRM);
    END;

    -- Criação da tabela PROFESSOR
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.PROFESSOR
        (
            CODPROFESSOR        NUMBER(10)   NOT NULL,
            NOMEPROF            VARCHAR2(40) NOT NULL,
            DATNASC             DATE         NOT NULL,
            CODGENERO           NUMBER(5)    NOT NULL,
            DATADMISSAO         DATE         NOT NULL,
            CODTITULACAO        NUMBER(10)   NOT NULL,
            CODDEPTO            NUMBER(10)   NOT NULL,
            CONSTRAINT PK_PROFESSOR_CODPROFESSOR PRIMARY KEY (CODPROFESSOR),
            CONSTRAINT FK_PROFESSOR_CODDEPTO     FOREIGN KEY (CODDEPTO) REFERENCES ' || v_user_name || '.DEPARTAMENTO (CODDEPTO),
            CONSTRAINT FK_PROFESSOR_CODTITULACAO FOREIGN KEY (CODTITULACAO) REFERENCES ' || v_user_name || '.TITULACAO (CODTITULACAO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela PROFESSOR criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela PROFESSOR: ' || SQLERRM);
    END;

    -- Criação da tabela REGIMETRABALHO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.REGIMETRABALHO
        (
            CODREGIME           NUMBER(10)   NOT NULL,
            REGIME              VARCHAR2(15) NOT NULL,
            QTDEHORA            NUMBER(5)    NOT NULL,
            CONSTRAINT PK_REGIMETRABALHO_CODREGIME PRIMARY KEY (CODREGIME)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela REGIMETRABALHO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela REGIMETRABALHO: ' || SQLERRM);
    END;

    -- Criação da tabela TIPOCURSO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.TIPOCURSO
        (
            CODTIPOCURSO        NUMBER(10)   NOT NULL,
            TIPOCURSO           VARCHAR2(32) NOT NULL,
            CONSTRAINT PK_TIPOCURSO_CODTIPOCURSO PRIMARY KEY (CODTIPOCURSO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela TIPOCURSO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela TIPOCURSO: ' || SQLERRM);
    END;

    -- Criação da tabela PAGAMENTO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.PAGAMENTO
        (
            CODPAGAMENTO         NUMBER(10)   NOT NULL,
            CODTIPOCURSO         NUMBER(10)   NOT NULL,
            CODTITULACAO         NUMBER(10)   NOT NULL,
            NIVEL                NUMBER(3)    NOT NULL,
            CODCARREIRA          NUMBER(10)   NOT NULL,
            VALORHORAULA         NUMBER(6,2)  NOT NULL,
            HORAATIVIDADE        NUMBER(6,2)  NOT NULL,
            DSR                  NUMBER(8,2)  NOT NULL,
            CONSTRAINT PK_PAGAMENTO_CODPAGAMENTO PRIMARY KEY (CODPAGAMENTO),
            CONSTRAINT FK_PAGAMENTO_CODTIPOCURSO FOREIGN KEY (CODTIPOCURSO) REFERENCES ' || v_user_name || '.TIPOCURSO(CODTIPOCURSO),
            CONSTRAINT FK_PAGAMENTO_CODTITULACAO FOREIGN KEY (CODTITULACAO) REFERENCES ' || v_user_name || '.TITULACAO(CODTITULACAO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela PAGAMENTO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela PAGAMENTO: ' || SQLERRM);
    END;

    -- Criação da tabela DISCIPLINA
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.DISCIPLINA
        (
            CODDISCIPLINA         NUMBER(10)   NOT NULL,
            CHAVEDISCIPLINA       VARCHAR2(17) NOT NULL,
            CODCURSO              NUMBER(10)   NOT NULL,
            CODDEPTO              NUMBER(10)   NOT NULL,
            NOMEDISCIPLINA        VARCHAR2(80) NOT NULL,
            SERIECURSO            NUMBER(3)    NOT NULL,
            CONSTRAINT PK_DISCIPLINA_CODDISCIPLINA PRIMARY KEY (CODDISCIPLINA),
            CONSTRAINT FK_DISCIPLINA_CODCURSO      FOREIGN KEY (CODCURSO) REFERENCES ' || v_user_name || '.CURSO(CODCURSO),
            CONSTRAINT FK_DISCIPLINA_CODDEPTO      FOREIGN KEY (CODDEPTO) REFERENCES ' || v_user_name || '.DEPARTAMENTO(CODDEPTO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela DISCIPLINA criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela DISCIPLINA: ' || SQLERRM);
    END;

    -- Criação da tabela MATRICULA
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.MATRICULA
        (
            CHAVEMATRICULA       CHAR(15)     NOT NULL,
            CODMATRICULA         CHAR(11)     NOT NULL,
            RA                   NUMBER(10)   NOT NULL,
            CODCURSO             NUMBER(10)   NOT NULL,
            SERIE                NUMBER(3)    NOT NULL,
            CODTURNO             NUMBER(3)    NOT NULL,
            CODUNIDADE           NUMBER(10)   NOT NULL,
            UNIDADE              VARCHAR2(10) NOT NULL,
            CODTURMA             CHAR(7)      NOT NULL,
            SIGLATURNO           CHAR(2)      NOT NULL,
            TIPOCURSO            VARCHAR2(12) NOT NULL,
            DATAMATRICULA        DATE         NOT NULL,
            CODDISCIPLINA        NUMBER(10)   NOT NULL,
            ACRONDISCIPLINA      VARCHAR2(17) NOT NULL,
            SITUACAO             VARCHAR2(11) NOT NULL,
            CONSTRAINT PK_MATRICULA_CHAVEMATRICULA PRIMARY KEY (CHAVEMATRICULA),
            CONSTRAINT FK_MATRICULA_CODCURSO       FOREIGN KEY (CODCURSO) REFERENCES ' || v_user_name || '.CURSO(CODCURSO),
            CONSTRAINT FK_MATRICULA_CODDISCIPLINA  FOREIGN KEY (CODDISCIPLINA) REFERENCES ' || v_user_name || '.DISCIPLINA(CODDISCIPLINA),
            CONSTRAINT FK_MATRICULA_CODUNIDADE     FOREIGN KEY (CODUNIDADE) REFERENCES ' || v_user_name || '.UNIDADE(CODUNIDADE)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela MATRICULA criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela MATRICULA: ' || SQLERRM);
    END;

    -- Criação da tabela GENERO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.GENERO
        (
            CODGENERO            NUMBER(5)    NOT NULL,
            GENERO               VARCHAR2(70) NOT NULL,
            DESCRICAO            VARCHAR2(212),
            CONSTRAINT PK_GENERO_CODGENERO PRIMARY KEY (CODGENERO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela GENERO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela GENERO: ' || SQLERRM);
    END;

    -- Criação da tabela ESTADOCIVIL
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.ESTADOCIVIL
        (
            CODECIVIL            NUMBER(5)    NOT NULL,
            ESTADOCIVIL          VARCHAR2(10) NOT NULL,
            CONSTRAINT PK_ESTADOCIVIL_CODECIVIL PRIMARY KEY (CODECIVIL)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela ESTADOCIVIL criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela ESTADOCIVIL: ' || SQLERRM);
    END;

    -- Criação da tabela ALUNO
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.ALUNO
        (
            RA                   NUMBER(10)    NOT NULL,
            NOMEALUNO            VARCHAR2(100) NOT NULL,
            CODCURSO             NUMBER(10)    NOT NULL,
            CODGENERO            NUMBER(5)     NOT NULL,
            CODECIVIL            NUMBER(5)     NOT NULL,
            DATNASC              DATE          NOT NULL,
            LOGRADOURO           VARCHAR2(16),
            ENDERECO             VARCHAR2(100),
            NUMERO               NUMBER(5),
            COMPLEMENTO          VARCHAR2(100),
            BAIRRO               VARCHAR2(60),
            CIDADE               VARCHAR2(40),
            UF                   VARCHAR2(3),
            REGIAO               VARCHAR2(16),
            PAIS                 CHAR(2),
            CEP                  CHAR(8),
            EMAIL                VARCHAR2(60),
            TELEFONE             VARCHAR2(20),
            SITUACAO             VARCHAR2(11) NOT NULL,
            CONSTRAINT PK_ALUNO_RA PRIMARY KEY (RA),
            CONSTRAINT FK_ALUNO_CODCURSO  FOREIGN KEY (CODCURSO)  REFERENCES ' || v_user_name || '.CURSO(CODCURSO),
            CONSTRAINT FK_ALUNO_CODGENERO FOREIGN KEY (CODGENERO) REFERENCES ' || v_user_name || '.GENERO(CODGENERO),
            CONSTRAINT FK_ALUNO_CODECIVIL FOREIGN KEY (CODECIVIL) REFERENCES ' || v_user_name || '.ESTADOCIVIL(CODECIVIL)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela ALUNO criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela ALUNO: ' || SQLERRM);
    END;

    -- Criação da tabela BOLSISTA
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.BOLSISTA
        (
            RA                   NUMBER(10)   NOT NULL,
            CODCURSO             NUMBER(10)   NOT NULL,
            CODBOLSA             NUMBER(10)   NOT NULL,
            CONSTRAINT PK_BOLSISTA_RA       PRIMARY KEY (RA),
            CONSTRAINT FK_BOLSISTA_CODCURSO FOREIGN KEY (CODCURSO) REFERENCES ' || v_user_name || '.CURSO(CODCURSO),
            CONSTRAINT FK_BOLSISTA_CODBOLSA FOREIGN KEY (CODBOLSA) REFERENCES ' || v_user_name || '.BOLSA(CODBOLSA)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela BOLSISTA criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela BOLSISTA: ' || SQLERRM);
    END;

    -- Criação da tabela BOLETIM
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.BOLETIM
        (
            CHAVEMATRICULA       CHAR(15)     NOT NULL,
            CODMATRICULA         CHAR(11)     NOT NULL,
            RA                   NUMBER(10)   NOT NULL,
            CODCURSO             NUMBER(10)   NOT NULL,
            SERIE                NUMBER(3)    NOT NULL,
            CODDISCIPLINA        NUMBER(10)   NOT NULL,
            SIGLADISCIPLINA      VARCHAR2(17) NOT NULL,
            NOTAN1               NUMBER(5,2),
            NOTAN2               NUMBER(5,2),
            NOTAAPS              NUMBER(5,2),
            CONSTRAINT PK_BOLETIM_CHAVEMATRICULA PRIMARY KEY (CHAVEMATRICULA),
            CONSTRAINT FK_BOLETIM_CODCURSO       FOREIGN KEY (CODCURSO) REFERENCES ' || v_user_name || '.CURSO(CODCURSO),
            CONSTRAINT FK_BOLETIM_CODDISCIPLINA  FOREIGN KEY (CODDISCIPLINA) REFERENCES ' || v_user_name || '.DISCIPLINA(CODDISCIPLINA)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela BOLETIM criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela BOLETIM: ' || SQLERRM);
    END;

    -- Criação da tabela GRADE
    BEGIN
        EXECUTE IMMEDIATE 'CREATE TABLE ' || v_user_name || '.GRADE
        (
            CODMATRICULA         CHAR(11)     NOT NULL,
            CHAVEMATRICULA       CHAR(15)     NOT NULL,
            UNIDADE              VARCHAR2(10) NOT NULL,
            CODCOORDENADOR       NUMBER(10)   NOT NULL,
            SIGLACURSO           CHAR(6)      NOT NULL,
            CODCURSO             CHAR(3)      NOT NULL,
            SERIE                NUMBER(3)    NOT NULL,
            CODDISCIPLINA        NUMBER(10)   NOT NULL,
            ANOAGENDA            NUMBER(4)    NOT NULL,
            SEMLETIVO            NUMBER(2)    NOT NULL,
            SIGLADISCIPLINA      VARCHAR2(18) NOT NULL,
            CODTURMA             CHAR(7)      NOT NULL,
            SIGLATURNO           CHAR(2)      NOT NULL,
            HORARIO              CHAR(12)     NOT NULL,
            DIASSEMANA           VARCHAR2(13) NOT NULL,
            CODPROFESSOR         NUMBER(10)   NOT NULL,
            CODTITULACAO         NUMBER(10)   NOT NULL,
            CONSTRAINT PK_GRADE_CHAVEMATRICULA PRIMARY KEY (CHAVEMATRICULA),
            CONSTRAINT FK_GRADE_CODCOORDENADOR FOREIGN KEY (CODCOORDENADOR) REFERENCES ' || v_user_name || '.PROFESSOR(CODPROFESSOR),
            CONSTRAINT FK_GRADE_CODDISCIPLINA  FOREIGN KEY (CODDISCIPLINA) REFERENCES ' || v_user_name || '.DISCIPLINA(CODDISCIPLINA),
            CONSTRAINT FK_GRADE_CODPROFESSOR   FOREIGN KEY (CODPROFESSOR) REFERENCES ' || v_user_name || '.PROFESSOR(CODPROFESSOR),
            CONSTRAINT FK_GRADE_CODTITULACAO   FOREIGN KEY (CODTITULACAO) REFERENCES ' || v_user_name || '.TITULACAO(CODTITULACAO)
        )';
        DBMS_OUTPUT.PUT_LINE('Tabela GRADE criada com sucesso.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao criar a tabela GRADE: ' || SQLERRM);
    END;

    DBMS_OUTPUT.PUT_LINE('Script executado com sucesso.');
END;
/