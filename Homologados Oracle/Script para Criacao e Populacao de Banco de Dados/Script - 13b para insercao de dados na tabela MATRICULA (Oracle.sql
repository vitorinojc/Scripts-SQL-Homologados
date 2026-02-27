/*
    Cursos       :
                 
    Objetivo    : Inserir um grupo de tuplas no banco de dados criado
                  em sala, na tabela MATRICULA 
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
    BULK COLLECT / FORALL.
*/

-- Ajustar o buffer de DBMS_OUTPUT para o limite máximo permitido
BEGIN
  DBMS_OUTPUT.ENABLE(NULL); -- NULL ajusta o buffer para o limite máximo
END;
/

-- Conectar como SYSDBA ou um usuário com privilégios para criar diretórios
-- Conceder permissões de leitura e escrita para o usuário C##T_TERNOITE
BEGIN
  EXECUTE IMMEDIATE 'GRANT CREATE ANY DIRECTORY TO C##T_TERNOITE';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões de criação de diretórios: ' || SQLERRM);
END;
/

-- Criar o diretório no Oracle
BEGIN
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY CSV_DIR AS ''C:\app\Vitorino\Oracle\21c\oradata\XE''';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Diretório já existe ou erro ao criar diretório: ' || SQLERRM);
END;
/

-- Conceder permissões de leitura e escrita no diretório CSV_DIR
BEGIN
  EXECUTE IMMEDIATE 'GRANT READ, WRITE ON DIRECTORY CSV_DIR TO C##T_TERNOITE';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões de leitura/escrita: ' || SQLERRM);
END;
/

-- Verificar se a tabela temporária TEMP_MATRICULA existe
BEGIN
  BEGIN
    EXECUTE IMMEDIATE 'TRUNCATE TABLE C##T_TERNOITE.TEMP_MATRICULA';
    DBMS_OUTPUT.PUT_LINE('Tabela TEMP_MATRICULA truncada com sucesso.');
  EXCEPTION
    WHEN OTHERS THEN
      IF SQLCODE = -942 THEN
        DBMS_OUTPUT.PUT_LINE('Tabela TEMP_MATRICULA não existe, criando a tabela...');
        EXECUTE IMMEDIATE '
          CREATE GLOBAL TEMPORARY TABLE C##T_TERNOITE.TEMP_MATRICULA (
            CHAVEMATRICULA     CHAR(15)     NOT NULL,
            CODMATRICULA       CHAR(11)     NOT NULL,
            RA                 NUMBER(10)   NOT NULL,
            CODCURSO           NUMBER(10)   NOT NULL,
            SERIE              NUMBER(3)    NOT NULL,
            CODTURNO           NUMBER(3)    NOT NULL,
            CODUNIDADE         NUMBER(10)   NOT NULL,
            UNIDADE            VARCHAR2(100) NOT NULL, -- Aumentado para evitar truncamento
            CODTURMA           CHAR(7)      NOT NULL,
            SIGLATURNO         CHAR(2)      NOT NULL,
            TIPOCURSO          VARCHAR2(20) NOT NULL, -- Aumentado para evitar truncamento
            DATAMATRICULA      DATE         NOT NULL,
            CODDISCIPLINA      NUMBER(10)   NOT NULL,
            ACRONDISCIPLINA    VARCHAR2(30) NOT NULL, -- Aumentado para evitar truncamento
            SITUACAO           VARCHAR2(20) NOT NULL  -- Aumentado para evitar truncamento
          ) ON COMMIT PRESERVE ROWS';
        DBMS_OUTPUT.PUT_LINE('Tabela TEMP_MATRICULA criada com sucesso.');
      ELSE
        RAISE;
      END IF;
  END;
END;
/
-- Processo de leitura do arquivo MATRICULA.csv e importação dos dados
DECLARE
    v_file UTL_FILE.FILE_TYPE;
    v_line VARCHAR2(32767); -- Aumentado para suportar linhas longas
    v_data C##T_TERNOITE.TEMP_MATRICULA%ROWTYPE;
    v_delimiter CHAR(1) := ';';
    v_log_file UTL_FILE.FILE_TYPE;
    v_end_of_file BOOLEAN := FALSE;

    TYPE matricula_rec IS RECORD (
        CHAVEMATRICULA  C##T_TERNOITE.TEMP_MATRICULA.CHAVEMATRICULA%TYPE,
        CODMATRICULA    C##T_TERNOITE.TEMP_MATRICULA.CODMATRICULA%TYPE,
        RA              C##T_TERNOITE.TEMP_MATRICULA.RA%TYPE,
        CODCURSO        C##T_TERNOITE.TEMP_MATRICULA.CODCURSO%TYPE,
        SERIE           C##T_TERNOITE.TEMP_MATRICULA.SERIE%TYPE,
        CODTURNO        C##T_TERNOITE.TEMP_MATRICULA.CODTURNO%TYPE,
        CODUNIDADE      C##T_TERNOITE.TEMP_MATRICULA.CODUNIDADE%TYPE,
        UNIDADE         C##T_TERNOITE.TEMP_MATRICULA.UNIDADE%TYPE,
        CODTURMA        C##T_TERNOITE.TEMP_MATRICULA.CODTURMA%TYPE,
        SIGLATURNO      C##T_TERNOITE.TEMP_MATRICULA.SIGLATURNO%TYPE,
        TIPOCURSO       C##T_TERNOITE.TEMP_MATRICULA.TIPOCURSO%TYPE,
        DATAMATRICULA   C##T_TERNOITE.TEMP_MATRICULA.DATAMATRICULA%TYPE,
        CODDISCIPLINA   C##T_TERNOITE.TEMP_MATRICULA.CODDISCIPLINA%TYPE,
        ACRONDISCIPLINA C##T_TERNOITE.TEMP_MATRICULA.ACRONDISCIPLINA%TYPE,
        SITUACAO        C##T_TERNOITE.TEMP_MATRICULA.SITUACAO%TYPE
    );
    TYPE matricula_tbl IS TABLE OF matricula_rec;
    l_data matricula_tbl;

BEGIN
    v_file := UTL_FILE.FOPEN('CSV_DIR', 'MATRICULA.csv', 'R');
    v_log_file := UTL_FILE.FOPEN('CSV_DIR', 'matricula.log', 'W');

    UTL_FILE.PUT_LINE(v_log_file, 'Início da execução do script.');

    WHILE NOT v_end_of_file LOOP
        BEGIN
            UTL_FILE.GET_LINE(v_file, v_line);
            IF UTL_FILE.IS_OPEN(v_file) THEN
                UTL_FILE.PUT_LINE(v_log_file, 'Linha lida: ' || SUBSTR(v_line, 1, 32767));

                v_data.CHAVEMATRICULA := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 1);
                v_data.CODMATRICULA := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 2);
                v_data.RA := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 3));
                v_data.CODCURSO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 4));
                v_data.SERIE := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 5));
                v_data.CODTURNO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 6));
                v_data.CODUNIDADE := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 7));
                v_data.UNIDADE := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 8);
                v_data.CODTURMA := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 9);
                v_data.SIGLATURNO := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 10);
                v_data.TIPOCURSO := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 11);
                v_data.DATAMATRICULA := TO_DATE(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 12), 'DD/MM/YY');
                v_data.CODDISCIPLINA := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 13));
                v_data.ACRONDISCIPLINA := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 14);
                v_data.SITUACAO := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 15);

                INSERT INTO C##T_TERNOITE.TEMP_MATRICULA VALUES (
                    v_data.CHAVEMATRICULA, v_data.CODMATRICULA, v_data.RA, v_data.CODCURSO,
                    v_data.SERIE, v_data.CODTURNO, v_data.CODUNIDADE, v_data.UNIDADE,
                    v_data.CODTURMA, v_data.SIGLATURNO, v_data.TIPOCURSO,
                    v_data.DATAMATRICULA, v_data.CODDISCIPLINA,
                    v_data.ACRONDISCIPLINA, v_data.SITUACAO
                );

            ELSE
                v_end_of_file := TRUE;
            END IF;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_end_of_file := TRUE;
            WHEN OTHERS THEN
                UTL_FILE.PUT_LINE(v_log_file, 'Erro ao processar linha: ' || SQLERRM);
                UTL_FILE.PUT_LINE(v_log_file, 'Linha que causou o erro: ' || v_line);
        END;
    END LOOP;

    UTL_FILE.FCLOSE(v_file);

    UTL_FILE.PUT_LINE(v_log_file, 'Início da transferência para a tabela MATRICULA.');

-- Transferir dados da tabela temporária para a tabela MATRICULA
-- Transferir dados da tabela temporária para a tabela MATRICULA
BEGIN
    -- Carregar os dados da tabela temporária
    SELECT *
    BULK COLLECT INTO l_data
    FROM C##T_TERNOITE.TEMP_MATRICULA;

    -- Processar cada registro individualmente para capturar erros
    FOR i IN INDICES OF l_data LOOP
        BEGIN
            -- Tentativa de inserir um registro na tabela MATRICULA
            INSERT INTO C##T_TERNOITE.MATRICULA 
            (
                CHAVEMATRICULA,
                CODMATRICULA,
                RA,
                CODCURSO,
                SERIE,
                CODTURNO,
                CODUNIDADE,
                UNIDADE,
                CODTURMA,
                SIGLATURNO,
                TIPOCURSO,
                DATAMATRICULA,
                CODDISCIPLINA,
                ACRONDISCIPLINA,
                SITUACAO
            )
            VALUES 
            (
                l_data(i).CHAVEMATRICULA,
                l_data(i).CODMATRICULA,
                l_data(i).RA,
                l_data(i).CODCURSO,
                l_data(i).SERIE,
                l_data(i).CODTURNO,
                l_data(i).CODUNIDADE,
                l_data(i).UNIDADE,
                l_data(i).CODTURMA,
                l_data(i).SIGLATURNO,
                l_data(i).TIPOCURSO,
                l_data(i).DATAMATRICULA,
                l_data(i).CODDISCIPLINA,
                l_data(i).ACRONDISCIPLINA,
                l_data(i).SITUACAO
            );

        EXCEPTION
            WHEN OTHERS THEN
                -- Registrar no log os detalhes do erro
                IF SQLCODE = -2291 THEN -- Código de erro para violação de FK
                    UTL_FILE.PUT_LINE(v_log_file, 'Violação de chave estrangeira detectada.');
                    UTL_FILE.PUT_LINE(v_log_file, 'Registro problemático: CODDISCIPLINA=' || l_data(i).CODDISCIPLINA);
                ELSE
                    -- Registrar erros gerais
                    UTL_FILE.PUT_LINE(v_log_file, 'Erro ao inserir registro: ' || SQLERRM);
                END IF;
        END;
    END LOOP;

    -- Gravar no log o número de linhas processadas com sucesso
    UTL_FILE.PUT_LINE(v_log_file, 'Processo concluído. Linhas processadas com sucesso: ' || SQL%ROWCOUNT);

	EXCEPTION
		WHEN OTHERS THEN
			UTL_FILE.PUT_LINE(v_log_file, 'Erro durante o processamento: ' || SQLERRM);
	END;
END;
/