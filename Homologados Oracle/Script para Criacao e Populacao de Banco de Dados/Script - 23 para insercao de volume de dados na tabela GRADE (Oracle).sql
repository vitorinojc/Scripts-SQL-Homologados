/*
    Cursos       :
                 
    Objetivo    : Inserir um grupo de tuplas no banco de dados criado
                  em sala, na tabela GRADE 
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
  -- Conceder permissões no diretório
  EXECUTE IMMEDIATE 'GRANT READ, WRITE ON DIRECTORY CSV_DIR TO APP_USER';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões no diretório: ' || SQLERRM);
END;
/

BEGIN
  -- Criar o diretório
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY CSV_DIR AS ''C:\app\Vitorino\Oracle\21c\oradata\XE''';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao criar diretório: ' || SQLERRM);
END;
/

-- Verificar se a tabela GRADE_EXT existe e, se existir, excluí-la
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE APP_USER.GRADE_EXT';
  DBMS_OUTPUT.PUT_LINE('Tabela externa GRADE_EXT excluída com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN  -- ORA-00942: Tabela ou view não existe
      DBMS_OUTPUT.PUT_LINE('Erro ao excluir tabela externa: ' || SQLERRM);
    ELSE
      DBMS_OUTPUT.PUT_LINE('Tabela externa GRADE_EXT não existe.');
    END IF;
END;
/

-- Criação da tabela externa
CREATE TABLE APP_USER.GRADE_EXT 
(
    CODMATRICULA       CHAR(11),
    CHAVEMATRICULA     CHAR(15),
    UNIDADE            CHAR(10),
    CODCOORDENADOR     CHAR(10),
    SIGLACURSO         CHAR(6),
    CODCURSO           CHAR(3),
    SERIE              CHAR(3),
    CODDISCIPLINA      CHAR(10),
    ANOAGENDA          CHAR(4),
    SEMLETIVO          CHAR(2),
    SIGLADISCIPLINA    CHAR(18),
    CODTURMA           CHAR(7),
    SIGLATURNO         CHAR(2),
    HORARIO            CHAR(12),
    DIASSEMANA         CHAR(13),
    CODPROFESSOR       CHAR(10),
    CODTITULACAO       CHAR(10)
)
ORGANIZATION EXTERNAL 
(
  TYPE ORACLE_LOADER
  DEFAULT DIRECTORY CSV_DIR
  ACCESS PARAMETERS 
  (
    RECORDS DELIMITED BY NEWLINE
    FIELDS TERMINATED BY ';'
    LRTRIM
    MISSING FIELD VALUES ARE NULL
    (
      CODMATRICULA       CHAR(11),
      CHAVEMATRICULA     CHAR(15),
      UNIDADE            CHAR(10),
      CODCOORDENADOR     CHAR(10),
      SIGLACURSO         CHAR(6),
      CODCURSO           CHAR(3),
      SERIE              CHAR(3),
      CODDISCIPLINA      CHAR(10),
      ANOAGENDA          CHAR(4),
      SEMLETIVO          CHAR(2),
      SIGLADISCIPLINA    CHAR(18),
      CODTURMA           CHAR(7),
      SIGLATURNO         CHAR(2),
      HORARIO            CHAR(12),
      DIASSEMANA         CHAR(13),
      CODPROFESSOR       CHAR(10),
      CODTITULACAO       CHAR(10)
    )
  )
  LOCATION ('GRADE.csv')
)
REJECT LIMIT UNLIMITED;

-- Procedimento para gerar logs usando UTL_FILE
DECLARE
  v_log_file UTL_FILE.FILE_TYPE;
  v_log_message VARCHAR2(4000);
  v_row_count NUMBER := 0;
  v_duplicate_count NUMBER := 0;
BEGIN
  -- Abrir o arquivo de log para escrita
  v_log_file := UTL_FILE.FOPEN('CSV_DIR', 'GRADE_EXT.log', 'w');

  -- Registrar início do processo
  v_log_message := 'Iniciando processo de inserção de dados na tabela GRADE.';
  UTL_FILE.PUT_LINE(v_log_file, v_log_message);
  DBMS_OUTPUT.PUT_LINE(v_log_message);

  -- Verificar se a tabela GRADE_EXT contém dados
  SELECT COUNT(*) INTO v_row_count FROM APP_USER.GRADE_EXT;
  v_log_message := 'Número de registros na tabela GRADE_EXT: ' || v_row_count;
  UTL_FILE.PUT_LINE(v_log_file, v_log_message);
  DBMS_OUTPUT.PUT_LINE(v_log_message);

  -- Verificar duplicações na tabela GRADE_EXT
  FOR rec IN (SELECT CHAVEMATRICULA, COUNT(*) AS cnt
              FROM APP_USER.GRADE_EXT
              GROUP BY CHAVEMATRICULA
              HAVING COUNT(*) > 1) LOOP
    v_log_message := 'CHAVEMATRICULA duplicada: ' || rec.CHAVEMATRICULA || ' - Ocorrências: ' || rec.cnt;
    UTL_FILE.PUT_LINE(v_log_file, v_log_message);
    DBMS_OUTPUT.PUT_LINE(v_log_message);
    v_duplicate_count := v_duplicate_count + 1;
  END LOOP;

  IF v_duplicate_count > 0 THEN
    v_log_message := 'Total de CHAVEMATRICULA duplicadas: ' || v_duplicate_count;
    UTL_FILE.PUT_LINE(v_log_file, v_log_message);
    DBMS_OUTPUT.PUT_LINE(v_log_message);
  ELSE
    v_log_message := 'Nenhuma CHAVEMATRICULA duplicada encontrada.';
    UTL_FILE.PUT_LINE(v_log_file, v_log_message);
    DBMS_OUTPUT.PUT_LINE(v_log_message);
  END IF;

  -- Inserir dados da tabela externa na tabela GRADE (ignorando duplicatas)
  BEGIN
    INSERT INTO APP_USER.GRADE (CODMATRICULA, CHAVEMATRICULA, UNIDADE, CODCOORDENADOR,
                                SIGLACURSO, CODCURSO, SERIE, CODDISCIPLINA, ANOAGENDA,
                                SEMLETIVO, SIGLADISCIPLINA, CODTURMA, SIGLATURNO,
                                HORARIO, DIASSEMANA, CODPROFESSOR, CODTITULACAO)
    SELECT 
          CODMATRICULA, CHAVEMATRICULA, UNIDADE, CODCOORDENADOR,
          SIGLACURSO, CODCURSO, SERIE, CODDISCIPLINA, ANOAGENDA,
          SEMLETIVO, SIGLADISCIPLINA, CODTURMA, SIGLATURNO,
          HORARIO, DIASSEMANA, CODPROFESSOR, CODTITULACAO
    FROM APP_USER.GRADE_EXT
    WHERE CHAVEMATRICULA NOT IN (SELECT CHAVEMATRICULA FROM APP_USER.GRADE);

    -- Registrar sucesso no log
    v_row_count := SQL%ROWCOUNT;
    v_log_message := 'Dados inseridos com sucesso na tabela GRADE. Registros inseridos: ' || v_row_count;
    UTL_FILE.PUT_LINE(v_log_file, v_log_message);
    DBMS_OUTPUT.PUT_LINE(v_log_message);
  EXCEPTION
    WHEN OTHERS THEN
      -- Registrar erro no log
      v_log_message := 'Erro ao inserir dados na tabela GRADE: ' || SQLERRM;
      UTL_FILE.PUT_LINE(v_log_file, v_log_message);
      DBMS_OUTPUT.PUT_LINE(v_log_message);
  END;

  -- Fechar o arquivo de log
  UTL_FILE.FCLOSE(v_log_file);
EXCEPTION
  WHEN OTHERS THEN
    -- Em caso de erro ao manipular o arquivo de log
    DBMS_OUTPUT.PUT_LINE('Erro ao manipular o arquivo de log: ' || SQLERRM);
    IF UTL_FILE.IS_OPEN(v_log_file) THEN
      UTL_FILE.FCLOSE(v_log_file);
    END IF;
END;
/