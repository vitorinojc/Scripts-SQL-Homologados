/* ================================================================================
    Cursos       	:
                 
    Objetivo    	: Importar - de uma única vez -, 137 mil registros de arquivos 
					  padrão CSV para as tabelas do banco de dados de suporte às aulas 
					  práticas de banco de dados
    Data de criação	: 
	Última alteração:
	SGBD E VERSÃO:
    --------------
    - Banco de Dados: Oracle Database 12c, 18c, 19c, 21c (Multitenant)

    SISTEMA OPERACIONAL COMPATÍVEL:
    --------------------------------
    - Windows 10/11, Windows Server 2016/2019/2022
    - Linux (RHEL, Oracle Linux, Ubuntu, SUSE)

    RECURSOS NECESSÁRIOS:
    ----------------------
    - Privilégios `SYSDBA`
    - Permissão para criar diretórios e arquivos no sistema

==================================================================================

    Observação  : Vimos em exemplos anteriores o trabalho gerado para
                  inserir volume de dados em tabelas:
                  1) Dentro do padrão SQL/ANSI/ISO apenas uma linha/tupla
                     pode ser inserida por vez;
                  2) Na opção INSERT ALL, temos que repetir, para cada
                     linha/tupla, o cabeçalho, juntamente com as cláusulas
                     INTO e VALUES. Imagine se tivermos 1000 linhas de dados
                     em um script.
                     
    Como contornar esse processo de repetição e inserir - de uma única vez -,
    algumas centenas ou milhares de linhas em uma tabela?
    Temos três soluções possíveis:
                    1) Utilizar o próprio ambiente do Oracle SQL Developer;
                    2) Utilizar o SQL*Loader;
                    3) Utilizar a técnica BULK COLLECT / FORALL.
    
    Neste curso, vamos disponibilizar um exemplo para cada uma das três
    soluções apresentadas, mas neste script exemplificaremos a técnica
    Oracle SQL*Loader.
	
	O SQL*Loader é uma ferramenta robusta fornecida pelo Oracle para carregar 
	grandes volumes de dados de arquivos externos diretamente para tabelas do 
	banco de dados. Ele é extremamente eficiente e pode lidar com milhões de 
	registros com rapidez.

	Vantagens:
		Desempenho Elevado: Projetado para lidar com grandes volumes de dados.
		Suporte a diferentes formatos de arquivos: CSV, delimitado por tabulação,
		etc.
		Capacidade de manipulação de dados: Suporta funções complexas de 
		carregamento e transformação.
*/

-- Ajustar o buffer de DBMS_OUTPUT para 1 MB
BEGIN
  DBMS_OUTPUT.ENABLE(20000);
END;
/

ALTER SESSION SET CONTAINER = NOVOPDB;

BEGIN
  -- Criar o diretório onde serão armazenados os arquivos de suporte como:
  -- Datafile, tablespace, arquivos de log, arquivos CSV
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY CSV_DIR AS ''C:\app\Vitorino\oracle\21c\oradata\XE''';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao criar diretório: ' || SQLERRM);
END;
/

BEGIN
  -- Conceder permissões no diretório
  EXECUTE IMMEDIATE 'GRANT READ, WRITE ON DIRECTORY CSV_DIR TO NovoUsuario';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões no diretório: ' || SQLERRM);
END;
/

-- 2. Criação de Tabelas Externas para cada arquivo CSV
-- Tabela Externa para CURSO
CREATE TABLE NovoUsuario.ext_curso 
(
    CODCURSO             INT,
    SIGLACURSO           VARCHAR2(10),
    NOMECURSO            VARCHAR2(60),
    INTEGRALIZACAO       NUMBER(5),
    AUTORIZACAO          DATE,
    RECONHECIMENTO       DATE,
    NOTAREC              NUMBER(5,2)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
        DATE_FORMAT DATE MASK "YYYY-MM-DD"
    )
    LOCATION ('curso.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para VALORCURSO
CREATE TABLE NovoUsuario.ext_valorcurso 
(
    CODCURSO            INT,
    SEMLETIVO           NUMBER(5),
    ANO                 NUMBER(5),
    VALOR               NUMBER(8,2),
    MAJORACAO           DATE
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
        DATE_FORMAT DATE MASK "YYYY-MM-DD"
    )
    LOCATION ('valorcurso.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para BOLSA
CREATE TABLE NovoUsuario.ext_bolsa 
(
    CODBOLSA            INT,
    TIPOBOLSA           VARCHAR2(10),
    DESCONTO            NUMBER(3,2)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('bolsa.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para DEPARTAMENTO
CREATE TABLE NovoUsuario.ext_departamento 
(
    CODDEPTO            INT,
    NOMDEPTO            VARCHAR2(50),
    CODFACULDADE        INT,
    CODCOORDENADOR      INT
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('departamento.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para UNIDADE
CREATE TABLE NovoUsuario.ext_unidade 
(
    CODUNIDADE          INT,
    NOMEUNIDADE         VARCHAR2(15)
)
ORGANIZATION EXTERNAL (
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('unidade.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para FACULDADE
CREATE TABLE NovoUsuario.ext_faculdade 
(
    CODFACULDADE        INT,
    SIGLAFACULDADE      VARCHAR2(04),
    NOMEFACULDADE       VARCHAR2(60),
    CODUNIDADE          INT,
    ENDERECO            VARCHAR2(80)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('faculdade.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para TITULACAO
CREATE TABLE NovoUsuario.ext_titulacao 
(
    CODTITULACAO        INT,
    TITULACAO           VARCHAR2(30)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('titulacao.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para PROFESSOR (AJUSTE APLICADO AQUI)
CREATE TABLE NovoUsuario.ext_professor 
(
    CODPROFESSOR        INT,
    NOMEPROF            VARCHAR2(60),
    DATNASC             VARCHAR2(10),
    CODGENERO           INT,
    DATADMISSAO         VARCHAR2(10),
    CODTITULACAO        INT,
    CODDEPTO            INT
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
        (
          CODPROFESSOR,
          NOMEPROF,
          DATNASC        CHAR(10) DATE_FORMAT DATE MASK "dd-mm-yyyy",
          CODGENERO,
          DATADMISSAO    CHAR(10) DATE_FORMAT DATE MASK "dd-mm-yyyy",
          CODTITULACAO,
          CODDEPTO
        )
    )
    LOCATION ('professor.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para REGIMETRABALHO
CREATE TABLE NovoUsuario.ext_regimetrabalho 
(
    CODREGIME           INT,
    REGIME              VARCHAR2(15),
    QTDEHORA            INT
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('regimetrabalho.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para TIPOCURSO
CREATE TABLE NovoUsuario.ext_tipocurso 
(
    CODTIPOCURSO        NUMBER(10),
    TIPOCURSO           VARCHAR2(32)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('tipocurso.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para PAGAMENTO
CREATE TABLE NovoUsuario.ext_pagamento 
(
    CODPAGAMENTO        NUMBER(10),
    CODTIPOCURSO        NUMBER(10),
    CODTITULACAO        NUMBER(10),
    NIVEL               NUMBER(3),
    CODCARREIRA         NUMBER(10),
    VALORHORAULA        NUMBER(6,2),
    HORAATIVIDADE       NUMBER(6,2),
    DSR                 NUMBER(8,2)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('pagamento.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para DISCIPLINA
CREATE TABLE NovoUsuario.ext_disciplina 
(
    CODDISCIPLINA       NUMBER(10),
    CHAVEDISCIPLINA     VARCHAR2(17),
    CODCURSO            NUMBER(10),
    CODDEPTO            NUMBER(10),
    NOMEDISCIPLINA      VARCHAR2(80),
    SERIECURSO          NUMBER(3)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('disciplina.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para MATRICULA
CREATE TABLE NovoUsuario.ext_matricula 
(
    CHAVEMATRICULA      CHAR(15),
    CODMATRICULA        CHAR(11),
    RA                  NUMBER(10),
    CODCURSO            NUMBER(10),
    SERIE               NUMBER(3),
    CODTURNO            NUMBER(3),
    CODUNIDADE          NUMBER(10),
    UNIDADE             VARCHAR2(10),
    CODTURMA            CHAR(7),
    SIGLATURNO          CHAR(2),
    TIPOCURSO           VARCHAR2(12),
    DATAMATRICULA       DATE,
    CODDISCIPLINA       NUMBER(10),
    ACRONDISCIPLINA     VARCHAR2(17),
    SITUACAO            VARCHAR2(11)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
        DATE_FORMAT DATE MASK "YYYY-MM-DD"
    )
    LOCATION ('matricula.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para GENERO
CREATE TABLE NovoUsuario.ext_genero 
(
    CODGENERO           NUMBER(5),
    GENERO              VARCHAR2(70),
    DESCRICAO           VARCHAR2(212)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('genero.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para ESTADOCIVIL
CREATE TABLE NovoUsuario.ext_estadocivil 
(
    CODECIVIL           NUMBER(5),
    ESTADOCIVIL         VARCHAR2(10)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('estadocivil.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para ALUNO
CREATE TABLE NovoUsuario.ext_aluno 
(
    RA                  NUMBER(10),
    NOMEALUNO           VARCHAR2(100),
    CODCURSO            NUMBER(10),
    CODGENERO           NUMBER(5),
    CODECIVIL           NUMBER(5),
    DATNASC             CHAR(8),
    LOGRADOURO          VARCHAR2(16),
    ENDERECO            VARCHAR2(100),
    NUMERO              NUMBER(5),
    COMPLEMENTO         VARCHAR2(100),
    BAIRRO              VARCHAR2(60),
    CIDADE              VARCHAR2(40),
    UF                  VARCHAR2(3),
    REGIAO              VARCHAR2(16),
    PAIS                CHAR(2),
    CEP                 CHAR(8),
    EMAIL               VARCHAR2(60),
    TELEFONE            VARCHAR2(20),
    SITUACAO            VARCHAR2(11)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('aluno.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para BOLSISTA
CREATE TABLE NovoUsuario.ext_bolsista 
(
    RA                  NUMBER(10),
    CODCURSO            NUMBER(10),
    CODBOLSA            NUMBER(10)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('bolsista.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para BOLETIM
CREATE TABLE NovoUsuario.ext_boletim 
(
    CHAVEMATRICULA      CHAR(15),
    CODMATRICULA        CHAR(11),
    RA                  NUMBER(10),
    CODCURSO            NUMBER(10),
    SERIE               NUMBER(3),
    CODDISCIPLINA       NUMBER(10),
    SIGLADISCIPLINA     VARCHAR2(17),
    NOTAN1              NUMBER(5,2),
    NOTAN2              NUMBER(5,2),
    NOTAAPS             NUMBER(5,2)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('boletim.csv')
)
REJECT LIMIT UNLIMITED;

-- Tabela Externa para GRADE
CREATE TABLE NovoUsuario.ext_grade 
(
    CODMATRICULA        CHAR(11),
    CHAVEMATRICULA      CHAR(15),
    UNIDADE             VARCHAR2(10),
    CODCOORDENADOR      NUMBER(10),
    SIGLACURSO          CHAR(6),
    CODCURSO            CHAR(3),
    SERIE               NUMBER(3),
    CODDISCIPLINA       NUMBER(10),
    ANOAGENDA           NUMBER(4),
    SEMLETIVO           NUMBER(2),
    SIGLADISCIPLINA     VARCHAR2(18),
    CODTURMA            CHAR(7),
    SIGLATURNO          CHAR(2),
    HORARIO             CHAR(12),
    DIASSEMANA          VARCHAR2(13),
    CODPROFESSOR        NUMBER(10),
    CODTITULACAO        NUMBER(10)
)
ORGANIZATION EXTERNAL 
(
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY CSV_DIR
    ACCESS PARAMETERS 
    (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY ';'
        OPTIONALLY ENCLOSED BY '"' AND '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('grade.csv')
)
REJECT LIMIT UNLIMITED;

-- 3. Importação dos Dados e Registro de Logs
-- Nota: Esta parte só funcionará se as tabelas internas já existirem
DECLARE
    file_handle UTL_FILE.file_type;
BEGIN
    -- Abre o arquivo de log para escrita
    file_handle := UTL_FILE.fopen('CSV_DIR', 'import_log.txt', 'w');

    -- Importação da tabela ext_CURSO para a tabela CURSO
    BEGIN
        INSERT INTO NovoUsuario.CURSO (CODCURSO, SIGLACURSO, NOMECURSO, INTEGRALIZACAO, AUTORIZACAO,
                                       RECONHECIMENTO, NOTAREC)
        SELECT CODCURSO, SIGLACURSO, NOMECURSO, INTEGRALIZACAO, AUTORIZACAO, 
               RECONHECIMENTO, NOTAREC
        FROM NovoUsuario.ext_curso;
        UTL_FILE.put_line(file_handle, 'Importação da tabela CURSO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela CURSO: ' || SQLERRM);
    END;

    -- Importação para a tabela VALORCURSO
    BEGIN
        INSERT INTO NovoUsuario.VALORCURSO (CODCURSO, SEMLETIVO, ANO, VALOR, MAJORACAO)
        SELECT CODCURSO, SEMLETIVO, ANO, VALOR, MAJORACAO
        FROM NovoUsuario.ext_valorcurso;
        UTL_FILE.put_line(file_handle, 'Importação da tabela VALORCURSO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela VALORCURSO: ' || SQLERRM);
    END;

    -- Importação para a tabela BOLSA
    BEGIN
        INSERT INTO NovoUsuario.BOLSA (CODBOLSA, TIPOBOLSA, DESCONTO)
        SELECT CODBOLSA, TIPOBOLSA, DESCONTO
        FROM NovoUsuario.ext_bolsa;
        UTL_FILE.put_line(file_handle, 'Importação da tabela BOLSA concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela BOLSA: ' || SQLERRM);
    END;

    -- Importação para a tabela DEPARTAMENTO
    BEGIN
        INSERT INTO NovoUsuario.DEPARTAMENTO (CODDEPTO, NOMDEPTO, CODFACULDADE, CODCOORDENADOR)
        SELECT CODDEPTO, NOMDEPTO, CODFACULDADE, CODCOORDENADOR
        FROM NovoUsuario.ext_departamento;
        UTL_FILE.put_line(file_handle, 'Importação da tabela DEPARTAMENTO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela DEPARTAMENTO: ' || SQLERRM);
    END;

    -- Importação para a tabela UNIDADE
    BEGIN
        INSERT INTO NovoUsuario.UNIDADE (CODUNIDADE, NOMEUNIDADE)
        SELECT CODUNIDADE, NOMEUNIDADE
        FROM NovoUsuario.ext_unidade;
        UTL_FILE.put_line(file_handle, 'Importação da tabela UNIDADE concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela UNIDADE: ' || SQLERRM);
    END;

    -- Importação para a tabela FACULDADE
    BEGIN
        INSERT INTO NovoUsuario.FACULDADE (CODFACULDADE, SIGLAFACULDADE, NOMEFACULDADE, CODUNIDADE,
                                           ENDERECO)
        SELECT CODFACULDADE, SIGLAFACULDADE, NOMEFACULDADE, CODUNIDADE, ENDERECO
        FROM NovoUsuario.ext_faculdade;
        UTL_FILE.put_line(file_handle, 'Importação da tabela FACULDADE concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela FACULDADE: ' || SQLERRM);
    END;

    -- Importação para a tabela TITULACAO
    BEGIN
        INSERT INTO NovoUsuario.TITULACAO (CODTITULACAO, TITULACAO)
        SELECT CODTITULACAO, TITULACAO
        FROM NovoUsuario.ext_titulacao;
        UTL_FILE.put_line(file_handle, 'Importação da tabela TITULACAO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela TITULACAO: ' || SQLERRM);
    END;

    -- Importação para a tabela PROFESSOR (AJUSTE APLICADO AQUI)
    BEGIN
        INSERT INTO NovoUsuario.PROFESSOR (CODPROFESSOR, NOMEPROF, DATNASC, 
                                           CODGENERO, DATADMISSAO,
                                           CODTITULACAO, CODDEPTO)
        SELECT CODPROFESSOR, 
               NOMEPROF,
               TO_DATE(DATNASC, 'DD-MM-YYYY'),
               CODGENERO,
               TO_DATE(DATADMISSAO, 'DD-MM-YYYY'),
               CODTITULACAO, 
               CODDEPTO
        FROM NovoUsuario.ext_professor
        WHERE REGEXP_LIKE(DATNASC, '^[0-9]{2}-[0-9]{2}-[0-9]{4}$')
        AND   REGEXP_LIKE(DATADMISSAO, '^[0-9]{2}-[0-9]{2}-[0-9]{4}$');
        UTL_FILE.put_line(file_handle, 'Importação da tabela PROFESSOR concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela PROFESSOR: ' || SQLERRM);
    END;

    -- Importação para a tabela REGIMETRABALHO
    BEGIN
        INSERT INTO NovoUsuario.REGIMETRABALHO (CODREGIME, REGIME, QTDEHORA)
        SELECT CODREGIME, REGIME, QTDEHORA
        FROM NovoUsuario.ext_regimetrabalho;
        UTL_FILE.put_line(file_handle, 'Importação da tabela REGIMETRABALHO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela REGIMETRABALHO: ' || SQLERRM);
    END;

    -- Importação para a tabela TIPOCURSO
    BEGIN
        INSERT INTO NovoUsuario.TIPOCURSO (CODTIPOCURSO, TIPOCURSO)
        SELECT CODTIPOCURSO, TIPOCURSO
        FROM NovoUsuario.ext_tipocurso;
        UTL_FILE.put_line(file_handle, 'Importação da tabela TIPOCURSO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela TIPOCURSO: ' || SQLERRM);
    END;

    -- Importação para a tabela PAGAMENTO
    BEGIN
        INSERT INTO NovoUsuario.PAGAMENTO (CODPAGAMENTO, CODTIPOCURSO, CODTITULACAO, NIVEL, CODCARREIRA,
                               VALORHORAULA, HORAATIVIDADE, DSR)
        SELECT CODPAGAMENTO, CODTIPOCURSO, CODTITULACAO, NIVEL, CODCARREIRA, 
               VALORHORAULA, HORAATIVIDADE, DSR
        FROM NovoUsuario.ext_pagamento;
        UTL_FILE.put_line(file_handle, 'Importação da tabela PAGAMENTO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela PAGAMENTO: ' || SQLERRM);
    END;

    -- Importação para a tabela DISCIPLINA
    BEGIN
        INSERT INTO NovoUsuario.DISCIPLINA (CODDISCIPLINA, CHAVEDISCIPLINA, CODCURSO, CODDEPTO, 
                                NOMEDISCIPLINA, SERIECURSO)
        SELECT CODDISCIPLINA, CHAVEDISCIPLINA, CODCURSO, CODDEPTO, NOMEDISCIPLINA, 
               SERIECURSO
        FROM NovoUsuario.ext_disciplina;
        UTL_FILE.put_line(file_handle, 'Importação da tabela DISCIPLINA concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela DISCIPLINA: ' || SQLERRM);
    END;

    -- Importação para a tabela MATRICULA
    BEGIN
        INSERT INTO NovoUsuario.MATRICULA (CHAVEMATRICULA, CODMATRICULA, RA, CODCURSO, SERIE,  
                               CODTURNO, CODUNIDADE, UNIDADE, CODTURMA, SIGLATURNO, 
                               TIPOCURSO, DATAMATRICULA, CODDISCIPLINA, ACRONDISCIPLINA,
                               SITUACAO)
        SELECT CHAVEMATRICULA, CODMATRICULA, RA, CODCURSO, SERIE, CODTURNO, CODUNIDADE,
               UNIDADE, CODTURMA, SIGLATURNO, TIPOCURSO, DATAMATRICULA, CODDISCIPLINA, 
               ACRONDISCIPLINA, SITUACAO
        FROM NovoUsuario.ext_matricula;
        UTL_FILE.put_line(file_handle, 'Importação da tabela MATRICULA concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela MATRICULA: ' || SQLERRM);
    END;

    -- Importação para a tabela GENERO
    BEGIN
        INSERT INTO NovoUsuario.GENERO (CODGENERO, GENERO, DESCRICAO)
        SELECT CODGENERO, GENERO, DESCRICAO
        FROM NovoUsuario.ext_genero;
        UTL_FILE.put_line(file_handle, 'Importação da tabela GENERO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela GENERO: ' || SQLERRM);
    END;

    -- Importação para a tabela ESTADOCIVIL
    BEGIN
        INSERT INTO NovoUsuario.ESTADOCIVIL (CODECIVIL, ESTADOCIVIL)
        SELECT CODECIVIL, ESTADOCIVIL
        FROM NovoUsuario.ext_estadocivil;
        UTL_FILE.put_line(file_handle, 'Importação da tabela ESTADOCIVIL concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela ESTADOCIVIL: ' || SQLERRM);
    END;

    -- Importação para a tabela ALUNO
    BEGIN
        INSERT INTO NovoUsuario.ALUNO (RA, NOMEALUNO, CODCURSO, CODGENERO, CODECIVIL, DATNASC, 
                               LOGRADOURO, ENDERECO, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, 
                               UF, REGIAO, PAIS, CEP, EMAIL, TELEFONE, SITUACAO)
        SELECT RA, NOMEALUNO, CODCURSO, CODGENERO, CODECIVIL, DATNASC, LOGRADOURO, 
               ENDERECO, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, UF, REGIAO, PAIS, CEP, 
               EMAIL, TELEFONE, SITUACAO
        FROM NovoUsuario.ext_aluno;
        UTL_FILE.put_line(file_handle, 'Importação da tabela ALUNO concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela ALUNO: ' || SQLERRM);
    END;

    -- Importação para a tabela BOLSISTA
    BEGIN
        INSERT INTO NovoUsuario.BOLSISTA (RA, CODCURSO, CODBOLSA)
        SELECT RA, CODCURSO, CODBOLSA
        FROM NovoUsuario.ext_bolsista;
        UTL_FILE.put_line(file_handle, 'Importação da tabela BOLSISTA concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela BOLSISTA: ' || SQLERRM);
    END;

    -- Importação para a tabela BOLETIM
    BEGIN
        INSERT INTO NovoUsuario.BOLETIM (CHAVEMATRICULA, CODMATRICULA, RA, CODCURSO, SERIE, 
                             CODDISCIPLINA, SIGLADISCIPLINA, NOTAN1, NOTAN2, NOTAAPS)
        SELECT CHAVEMATRICULA, CODMATRICULA, RA, CODCURSO, SERIE, CODDISCIPLINA, 
               SIGLADISCIPLINA, NOTAN1, NOTAN2, NOTAAPS
        FROM NovoUsuario.ext_boletim;
        UTL_FILE.put_line(file_handle, 'Importação da tabela BOLETIM concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela BOLETIM: ' || SQLERRM);
    END;

    -- Importação para a tabela GRADE
    BEGIN
        INSERT INTO NovoUsuario.GRADE (CODMATRICULA, CHAVEMATRICULA, UNIDADE, CODCOORDENADOR, 
                           SIGLACURSO, CODCURSO, SERIE, CODDISCIPLINA, ANOAGENDA, 
                           SEMLETIVO, SIGLADISCIPLINA, CODTURMA, SIGLATURNO, HORARIO, 
                           DIASSEMANA, CODPROFESSOR, CODTITULACAO)
        SELECT CODMATRICULA, CHAVEMATRICULA, UNIDADE, CODCOORDENADOR, SIGLACURSO, 
               CODCURSO, SERIE, CODDISCIPLINA, ANOAGENDA, SEMLETIVO, SIGLADISCIPLINA, 
               CODTURMA, SIGLATURNO, HORARIO, DIASSEMANA, CODPROFESSOR, CODTITULACAO
        FROM NovoUsuario.ext_grade;
        UTL_FILE.put_line(file_handle, 'Importação da tabela GRADE concluída com sucesso');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.put_line(file_handle, 'Erro na importação da tabela GRADE: ' || SQLERRM);
    END;

    -- Fecha o arquivo de log
    UTL_FILE.fclose(file_handle);
EXCEPTION
    WHEN OTHERS THEN
        -- Em caso de erro, fecha o arquivo de log
        IF UTL_FILE.is_open(file_handle) THEN
            UTL_FILE.fclose(file_handle);
        END IF;
        DBMS_OUTPUT.PUT_LINE('Erro durante a importação: ' || SQLERRM);
        RAISE;
END;
/

-- 4. Limpeza das Tabelas Externas

DROP TABLE NovoUsuario.ext_curso;
DROP TABLE NovoUsuario.ext_valorcurso;
DROP TABLE NovoUsuario.ext_bolsa;
DROP TABLE NovoUsuario.ext_departamento;
DROP TABLE NovoUsuario.ext_unidade;
DROP TABLE NovoUsuario.ext_faculdade;
DROP TABLE NovoUsuario.ext_titulacao;
DROP TABLE NovoUsuario.ext_professor;
DROP TABLE NovoUsuario.ext_regimetrabalho;
DROP TABLE NovoUsuario.ext_tipocurso;
DROP TABLE NovoUsuario.ext_pagamento;
DROP TABLE NovoUsuario.ext_disciplina;
DROP TABLE NovoUsuario.ext_matricula;
DROP TABLE NovoUsuario.ext_genero;
DROP TABLE NovoUsuario.ext_estadocivil;
DROP TABLE NovoUsuario.ext_aluno;
DROP TABLE NovoUsuario.ext_bolsista;
DROP TABLE NovoUsuario.ext_boletim;
DROP TABLE NovoUsuario.ext_grade;
