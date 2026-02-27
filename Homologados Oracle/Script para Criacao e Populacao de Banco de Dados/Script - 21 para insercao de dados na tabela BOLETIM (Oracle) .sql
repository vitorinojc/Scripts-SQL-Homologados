/*
    Cursos       :
                 
    Objetivo    : Inserir um grupo de tuplas no banco de dados criado
                  em sala, na tabela BOLETIM 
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
  -- Criar o diretório CSV_DIR
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY CSV_DIR AS ''C:\app\Vitorino\Oracle\21c\oradata\XE''';
  DBMS_OUTPUT.PUT_LINE('Diretório CSV_DIR criado com sucesso.');

  -- Criar o diretório LOG_DIR para armazenar arquivos de LOG
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY LOG_DIR AS ''C:\app\Vitorino\Oracle\21c\oradata\XE\LOGS''';
  DBMS_OUTPUT.PUT_LINE('Diretório LOG_DIR criado com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao criar diretório: ' || SQLERRM);
END;
/

BEGIN
  -- Excluir a tabela externa BOLETIM_EXT, caso já exista
  EXECUTE IMMEDIATE 'DROP TABLE APP_USER.BOLETIM_EXT';
  DBMS_OUTPUT.PUT_LINE('Tabela externa BOLETIM_EXT excluída com sucesso.');
EXCEPTION
  WHEN OTHERS THEN
    IF SQLCODE != -942 THEN  -- ORA-00942: Tabela ou view não existe
      DBMS_OUTPUT.PUT_LINE('Erro ao excluir tabela externa: ' || SQLERRM);
    ELSE
      DBMS_OUTPUT.PUT_LINE('Tabela externa BOLETIM_EXT não existe.');
    END IF;
END;
/

-- Criação da tabela externa cuja estrutura é a mesma da Tabela BOLETIM
-- Criação da tabela externa
-- Importação das informações do arquivo BOLETIM.csv para a tabela externa
CREATE TABLE APP_USER.BOLETIM_EXT 
(
  CHAVEMATRICULA     CHAR(15),
  CODMATRICULA       CHAR(11),
  RA                 CHAR(10),
  CODCURSO           CHAR(10),
  SERIE              CHAR(3),
  CODDISCIPLINA      CHAR(10),
  SIGLADISCIPLINA    VARCHAR2(17),
  NOTAN1             NUMBER(5,2),
  NOTAN2             NUMBER(5,2),
  NOTAAPS            NUMBER(5,2)
)
-- Inicio do processo de importação
ORGANIZATION EXTERNAL 
(
  /* Definição do tipo de drive que será utilizado.
     ORACLE_LOADER é um driver que o Oracle Database utiliza para acessar, 
	 ler e interpretar os dados armazenados em arquivos externos ao banco de 
	 dados. Quando você cria uma tabela externa e define o tipo como 
	 ORACLE_LOADER, você está instruindo o Oracle a usar esse driver para 
	 carregar os dados na tabela externa.

	 Propósito: O ORACLE_LOADER permite que os dados de arquivos externos sejam 
	 tratados como se estivessem dentro do banco de dados, sem precisar 
	 realmente armazenar esses dados em uma tabela interna do Oracle. 
	 Isso é feito em tempo real, à medida que você consulta a tabela externa.
	*/
  TYPE ORACLE_LOADER
  -- Definindo qual diretório se encontra o arquivo BOLETIM.csv
  DEFAULT DIRECTORY CSV_DIR
  /* cláusula ACCESS PARAMETERS, onde você especifica detalhes como delimitadores
     de campo, formato de registro, manipulação de valores nulos, entre outros.
  */
  ACCESS PARAMETERS 
  (
    -- Os registros (linhas) do arquivo BOLETIM csv são delimitadas por NEWLINE
	-- No Windows NEWLINE representa os caracteres '/r/n'
	RECORDS DELIMITED BY NEWLINE
    -- Os campos serão separados por ';'
    FIELDS TERMINATED BY ';'
    -- No processo de importação os espaços em branco a esquerda e a direita serão
    -- removitos.	
    LRTRIM
	-- Se forem encontrados valores inválidos eles serão convertidos para NULL
    MISSING FIELD VALUES ARE NULL
	-- Estrutura do arquivo BOLETIM.csv
    (
      CHAVEMATRICULA     CHAR(15),
      CODMATRICULA       CHAR(11),
      RA                 CHAR(10),
      CODCURSO           CHAR(10),
      SERIE              CHAR(3),
      CODDISCIPLINA      CHAR(10),
      SIGLADISCIPLINA    CHAR(17),
      NOTAN1             FLOAT EXTERNAL,
      NOTAN2             FLOAT EXTERNAL,
      NOTAAPS            FLOAT EXTERNAL
    )
  )
  LOCATION ('BOLETIM.csv')
) 
REJECT LIMIT UNLIMITED;

-- Mensagem de sucesso após criação da tabela externa
BEGIN
  DBMS_OUTPUT.PUT_LINE('Tabela externa BOLETIM_EXT criada com sucesso.');
END;
/

-- Vencido o processo de importação dos dados do arquivo CSV para o arquivo
-- externo, o próximo passo será popular a tabela BOLETIM com os dados
-- constantes na tabela externa.
DECLARE
  v_error_count NUMBER := 0;  -- Contador de erros
  v_file_handle UTL_FILE.FILE_TYPE;  -- Handle para o arquivo de LOG
BEGIN
  -- Abrir o arquivo de LOG para escrita
  v_file_handle := UTL_FILE.FOPEN('LOG_DIR', 'BOLETIM_ERROR.log', 'a');

  -- Inserir dados na tabela BOLETIM
  INSERT INTO APP_USER.BOLETIM (CHAVEMATRICULA, CODMATRICULA, RA, CODCURSO, SERIE, CODDISCIPLINA, SIGLADISCIPLINA,
                                     NOTAN1, NOTAN2, NOTAAPS)
  SELECT CHAVEMATRICULA, CODMATRICULA, 
         TO_NUMBER(RA), 
         TO_NUMBER(CODCURSO), 
         TO_NUMBER(SERIE), 
         TO_NUMBER(CODDISCIPLINA), 
         SIGLADISCIPLINA,
         CASE 
             WHEN REGEXP_LIKE(TRIM(NOTAN1), '^-?\d+(\.\d+)?$') THEN TO_NUMBER(NOTAN1)
             ELSE NULL 
         END AS NOTAN1,
         CASE 
             WHEN REGEXP_LIKE(TRIM(NOTAN2), '^-?\d+(\.\d+)?$') THEN TO_NUMBER(NOTAN2)
             ELSE NULL 
         END AS NOTAN2,
         CASE 
             WHEN REGEXP_LIKE(TRIM(NOTAAPS), '^-?\d+(\.\d+)?$') THEN TO_NUMBER(NOTAAPS)
             ELSE NULL 
         END AS NOTAAPS
  FROM APP_USER.BOLETIM_EXT;

  -- Capturar o número de registros inseridos
  v_error_count := SQL%ROWCOUNT;
  DBMS_OUTPUT.PUT_LINE('Registros inseridos com sucesso: ' || v_error_count);

  -- Fechar o arquivo de LOG
  UTL_FILE.FCLOSE(v_file_handle);

EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro durante a inserção: ' || SQLERRM);
    -- Registrar o erro no arquivo de LOG
    IF UTL_FILE.IS_OPEN(v_file_handle) THEN
      UTL_FILE.PUT_LINE(v_file_handle, 'Erro: ' || SQLERRM || ' - Data: ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI:SS'));
      UTL_FILE.FCLOSE(v_file_handle);
    END IF;
END;
/