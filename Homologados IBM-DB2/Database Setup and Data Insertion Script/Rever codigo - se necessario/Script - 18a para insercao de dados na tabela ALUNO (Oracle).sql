/*
    Cursos       :
                 
    Objetivo    : Inserir um grupo de tuplas no banco de dados criado
                  em sala, na tabela ALUNO 
    Data        : 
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

-- Conectar como SYSDBA ou um usuário com privilégios para criar diretórios
-- Conceder permissões de leitura e escrita para o usuário APP_USER

/* Você vera abaixo, várias ocorrências da para EXCEPTION
   EXCEPTION é um recurso do Oracle para capturar erros gerados
   durante a execução de um bloco PL/SQL, o kernel do Oracle detecta a condição 
   de erro e gera uma exceção. Essa exceção pode então ser tratada na seção EXCEPTION
   Existem muitas exceções, mas podemos destacar:
   
	NO_DATA_FOUND	: Nenhum dado foi encontrado para uma consulta.
	TOO_MANY_ROWS	: Uma consulta retornou mais de uma linha quando apenas uma era esperada.
	ZERO_DIVIDE		: Tentativa de divisão por zero.
	INVALID_CURSOR	: Operação inválida em um cursor.
*/   

BEGIN
  -- Criar o diretório
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY CSV_DIR AS ''C:\app\Vitorino\oracle\21c\oradata\XE''';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao criar diretório: ' || SQLERRM);
END;
/

BEGIN
  -- Conceder permissões no diretório
  EXECUTE IMMEDIATE 'GRANT READ, WRITE ON DIRECTORY CSV_DIR TO APP_USER';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões no diretório: ' || SQLERRM);
END;
/

-- Verificar se a tabela aluno_ext existe e excluí-la se existir
BEGIN
  DECLARE
    v_table_exists NUMBER;
  BEGIN
    -- Verificar se a tabela aluno_ext existe
    SELECT COUNT(*)
    INTO v_table_exists
    FROM USER_TABLES
    WHERE TABLE_NAME = 'ALUNO_EXT';

    -- Se a tabela existir, excluí-la
    IF v_table_exists = 1 THEN
      EXECUTE IMMEDIATE 'DROP TABLE aluno_ext';
      DBMS_OUTPUT.PUT_LINE('Tabela aluno_ext excluída com sucesso.');
    END IF;
  EXCEPTION
    WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('Erro ao verificar ou excluir tabela externa: ' || SQLERRM);
  END;

  -- Criar a tabela externa aluno_ext
  EXECUTE IMMEDIATE '
    CREATE TABLE aluno_ext (
      RA                 NUMBER(10),
      NOMEALUNO          VARCHAR2(100),
      CODCURSO           NUMBER(10),
      CODGENERO          NUMBER(5),
      CODECIVIL          NUMBER(5),
      DATNASC            DATE,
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
      SITUACAO           VARCHAR2(11)
    )
    ORGANIZATION EXTERNAL (
      TYPE ORACLE_LOADER
      DEFAULT DIRECTORY CSV_DIR
      ACCESS PARAMETERS (
        RECORDS DELIMITED BY NEWLINE
        FIELDS TERMINATED BY '';''
        MISSING FIELD VALUES ARE NULL
        (
          RA                 CHAR(10),
          NOMEALUNO          CHAR(100),
          CODCURSO           CHAR(10),
          CODGENERO          CHAR(5),
          CODECIVIL          CHAR(5),
          DATNASC            CHAR(8) DATE_FORMAT DATE MASK ''DD/MM/YY'',
          LOGRADOURO         CHAR(16),
          ENDERECO           CHAR(100),
          NUMERO             CHAR(5),
          COMPLEMENTO        CHAR(100),
          BAIRRO             CHAR(60),
          CIDADE             CHAR(40),
          UF                 CHAR(3),
          REGIAO             CHAR(16),
          PAIS               CHAR(2),
          CEP                CHAR(8),
          EMAIL              CHAR(60),
          TELEFONE           CHAR(20),
          SITUACAO           CHAR(11)
        )
      )
      LOCATION (''ALUNO.csv'')
    )
    REJECT LIMIT UNLIMITED';
  DBMS_OUTPUT.PUT_LINE('Tabela externa criada com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao criar tabela externa: ' || SQLERRM);
END;
/

-- Inserir dados na tabela APP_USER.ALUNO a partir da tabela externa aluno_ext
BEGIN
  INSERT INTO APP_USER.ALUNO (
    RA, NOMEALUNO, CODCURSO, CODGENERO, CODECIVIL, DATNASC, LOGRADOURO, ENDERECO,
    NUMERO, COMPLEMENTO, BAIRRO, CIDADE, UF, REGIAO, PAIS, CEP, EMAIL, TELEFONE, SITUACAO
  )
  SELECT
    RA, NOMEALUNO, CODCURSO, CODGENERO, CODECIVIL, DATNASC, LOGRADOURO, ENDERECO,
    NUMERO, COMPLEMENTO, BAIRRO, CIDADE, UF, REGIAO, PAIS, CEP, EMAIL, TELEFONE, SITUACAO
  FROM aluno_ext;
  
  DBMS_OUTPUT.PUT_LINE('Dados inseridos com sucesso na tabela APP_USER.ALUNO.');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao inserir dados na tabela APP_USER.ALUNO: ' || SQLERRM);
END;
/