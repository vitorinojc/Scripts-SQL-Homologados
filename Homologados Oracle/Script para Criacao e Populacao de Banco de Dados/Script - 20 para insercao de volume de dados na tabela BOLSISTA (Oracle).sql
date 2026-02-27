/*
    Cursos       :
                 
    Objetivo    : Inserir um grupo de tuplas no banco de dados criado
                  em sala, na tabela BOLSISTA 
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
                    3) Utilizar tabelas externas
                    4) Utilizar a técnica BULK COLLECT / FORALL.
    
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

    Tabela externa é uma tabela no banco de dados Oracle cujo conteúdo reside fora
    do banco de dados, em um ou mais arquivos externos. O Oracle acessa esses 
    dados como se fossem uma tabela regular, mas sem realmente carregá-los no 
    banco de dados.

    Uso: É útil quando você deseja consultar, manipular ou processar dados 
    externos sem necessariamente carregar esses dados em uma tabela do Oracle. 
    Pode ser usada para ETL (extração, transformação e carga) ou para integrar 
    sistemas onde os dados são frequentemente atualizados ou alterados fora do 
    Oracle.    
*/

-- Ajustar o buffer de DBMS_OUTPUT para 1 MB
BEGIN
  DBMS_OUTPUT.ENABLE(20000);
END;
/

-- Criar o usuário APP_USER (se não existir)
BEGIN
  EXECUTE IMMEDIATE 'CREATE USER APP_USER IDENTIFIED BY senha';
  DBMS_OUTPUT.PUT_LINE('Usuário APP_USER criado com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE = -1920 THEN  -- ORA-01920: usuário já existe
      DBMS_OUTPUT.PUT_LINE('Usuário APP_USER já existe.');
    ELSE
      DBMS_OUTPUT.PUT_LINE('Erro ao criar usuário APP_USER: ' || SQLERRM);
    END IF;
END;
/

-- Conceder permissões ao usuário APP_USER
BEGIN
  EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE TO APP_USER';
  EXECUTE IMMEDIATE 'GRANT CREATE TABLE TO APP_USER';
  EXECUTE IMMEDIATE 'GRANT CREATE DIRECTORY TO APP_USER';
  DBMS_OUTPUT.PUT_LINE('Permissões concedidas ao usuário APP_USER.');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões: ' || SQLERRM);
END;
/

-- Criar o diretório CSV_DIR
BEGIN
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY CSV_DIR AS ''C:\app\Vitorino\Oracle\21c\oradata\XE''';
  DBMS_OUTPUT.PUT_LINE('Diretório CSV_DIR criado com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao criar diretório CSV_DIR: ' || SQLERRM);
END;
/

-- Verificar e excluir a tabela BOLSISTA_EXT (se existir)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE APP_USER.BOLSISTA_EXT';
  DBMS_OUTPUT.PUT_LINE('Tabela BOLSISTA_EXT excluída com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE = -942 THEN  -- ORA-00942: Tabela ou view não existe
      DBMS_OUTPUT.PUT_LINE('Tabela BOLSISTA_EXT não existe.');
    ELSE
      DBMS_OUTPUT.PUT_LINE('Erro ao excluir tabela BOLSISTA_EXT: ' || SQLERRM);
    END IF;
END;
/

-- Criar a tabela externa BOLSISTA_EXT
CREATE TABLE APP_USER.BOLSISTA_EXT (
  RA       NUMBER(10),
  CODCURSO NUMBER(10),
  CODBOLSA NUMBER(10)
)
ORGANIZATION EXTERNAL (
  TYPE ORACLE_LOADER
  DEFAULT DIRECTORY CSV_DIR
  ACCESS PARAMETERS (
    RECORDS DELIMITED BY NEWLINE
    FIELDS TERMINATED BY ';'
    MISSING FIELD VALUES ARE NULL
    (RA, CODCURSO, CODBOLSA)
  )
  LOCATION ('BOLSISTA.csv')
)
REJECT LIMIT UNLIMITED;

-- Criar um arquivo de LOG para registrar inconsistências
DECLARE
  v_log_file UTL_FILE.FILE_TYPE;
  v_log_message VARCHAR2(4000);
BEGIN
  -- Abrir o arquivo de LOG para escrita
  v_log_file := UTL_FILE.FOPEN('CSV_DIR', 'BOLSISTA_LOG.txt', 'W');

  -- Verificar se há registros rejeitados na tabela externa
  FOR rec IN (
			  SELECT * 
			  FROM APP_USER.BOLSISTA_EXT 
			  WHERE RA IS NULL OR CODCURSO IS NULL OR CODBOLSA IS NULL) 
  LOOP
    v_log_message := 'Registro rejeitado: RA=' || rec.RA || ', CODCURSO=' || rec.CODCURSO || ', CODBOLSA=' || rec.CODBOLSA;
    UTL_FILE.PUT_LINE(v_log_file, v_log_message);
  END LOOP;

  -- Fechar o arquivo de LOG
  UTL_FILE.FCLOSE(v_log_file);
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao criar arquivo de LOG: ' || SQLERRM);
    IF UTL_FILE.IS_OPEN(v_log_file) THEN
      UTL_FILE.FCLOSE(v_log_file);
    END IF;
END;
/

-- Inserir dados na tabela BOLSISTA
BEGIN
  INSERT INTO APP_USER.BOLSISTA (RA, CODCURSO, CODBOLSA)
  SELECT RA, CODCURSO, CODBOLSA
  FROM   APP_USER.BOLSISTA_EXT
  WHERE RA IS NOT NULL AND CODCURSO IS NOT NULL AND CODBOLSA IS NOT NULL;

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Dados inseridos com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao inserir dados: ' || SQLERRM);
    ROLLBACK;
END;
/