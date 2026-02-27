/* Cursos: 
   Objetivo: Inserir um grupo de tuplas no banco de dados criado
             em sala, na tabela PROFESSOR 
   Data: 
   Observação: Vimos em exemplos anteriores o trabalho gerado para
               inserir volume de dados e tabelas:
               1) Dentro do padrão SQL/ANSI /ISO, apenas uma linha/tupla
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
               3) Utilizar a técnica BULK COLLECT / FORALL

   Neste curso, vamos disponibilizar um exemplo para cada uma das três
   soluções apresentadas, mas neste script exemplificaremos a técnica
   BULK COLLECT / FORALL
*/

-- Conceder privilégio para criar diretórios a um usuário
GRANT CREATE ANY DIRECTORY TO APP_USER;

-- Criação do diretório no Oracle
CREATE OR REPLACE DIRECTORY CSV_DIR AS 'C:\app\Vitorino\Oracle\21c\oradata\XE';

-- Conceder permissões ao usuário
GRANT READ  ON DIRECTORY CSV_DIR TO APP_USER;
GRANT WRITE ON DIRECTORY CSV_DIR TO APP_USER;

-- Aumentar o tamanho do buffer de saida de mensagens do pacote DBMS_OUTPUT
/* Basicamente, ele permite que você armazene mensagens em um buffer para posterior 
   exibição. Isso é bastante útil para depuração e geração de logs durante a execução 
   de blocos PL/SQL
*/
BEGIN
    DBMS_OUTPUT.ENABLE(1000000); -- Até 1 MB de buffer
END;
/

-- Criação ou verificação da tabela temporária
BEGIN
    EXECUTE IMMEDIATE '
    CREATE GLOBAL TEMPORARY TABLE APP_USER.TEMP_PROFESSOR 
    (
        CODPROFESSOR    INT,
        NOMEPROF        VARCHAR2(100),
        DATNASC         DATE,
        CODGENERO       INT,
        DATADMISSAO     DATE,
        CODTITULACAO    INT,
        CODDEPTO        INT
    ) ON COMMIT PRESERVE ROWS';

    -- Criação do arquivo de Log para verificar se há alguma inconsistência no
	-- Arquivo CSV
    DECLARE
        v_file UTL_FILE.FILE_TYPE;
    BEGIN
        v_file := UTL_FILE.FOPEN('CSV_DIR', 'logs_professor.txt', 'A');
        UTL_FILE.PUT_LINE(v_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Tabela temporária criada com sucesso.');
        UTL_FILE.FCLOSE(v_file);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao registrar log: ' || SQLERRM);
            IF UTL_FILE.IS_OPEN(v_file) THEN
                UTL_FILE.FCLOSE(v_file);
            END IF;
    END;
EXCEPTION
    -- Neste bloco EXCEPTION é verificado se a tabela temporária TEMP_PROFESSOR já
	-- existe.IF SQLCODE = -955 THEN, caso contrário ocorreu um erro ao tentar criá-la
    WHEN OTHERS THEN
        -- Log manual 
        DECLARE
            v_file UTL_FILE.FILE_TYPE;
        BEGIN
            v_file := UTL_FILE.FOPEN('CSV_DIR', 'logs_professor.txt', 'A');
            IF SQLCODE = -955 THEN
			    -- registra o erro no arquivo de LOG
                UTL_FILE.PUT_LINE(v_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - A tabela temporária já existe.');
            ELSE
			    -- registra o erro no arquivo de LOG
                UTL_FILE.PUT_LINE(v_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Erro ao criar a tabela temporária: ' || SQLERRM);
                RAISE;
            END IF;
            UTL_FILE.FCLOSE(v_file);
        EXCEPTION
		    -- Se o erro for diferente do sinalizado nas linhas acima BLOCO IF ENDIF
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Erro ao registrar log: ' || SQLERRM);
                IF UTL_FILE.IS_OPEN(v_file) THEN
                    UTL_FILE.FCLOSE(v_file);
                END IF;
        END;
END;
/

-- Bloco para processar o arquivo CSV
-- Ler, formatar e escrever na tabela temporária TEMP_PROFESSOR
DECLARE
    v_file UTL_FILE.FILE_TYPE;
    v_log_file UTL_FILE.FILE_TYPE;
    v_line VARCHAR2(32767);
    TYPE professor_tbl IS TABLE OF APP_USER.TEMP_PROFESSOR%ROWTYPE;
    l_professors professor_tbl := professor_tbl();
    l_limit CONSTANT PLS_INTEGER := 1000;
    l_header_read BOOLEAN := FALSE;

BEGIN
    -- Abrir o arquivo CSV
    v_file := UTL_FILE.FOPEN('CSV_DIR', 'professor.csv', 'R');

    -- Abrir o arquivo de log
    v_log_file := UTL_FILE.FOPEN('CSV_DIR', 'logs_professor.txt', 'A');
    UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Arquivo CSV aberto com sucesso.');

    LOOP
        BEGIN
            -- Ler uma linha do arquivo CSV
            UTL_FILE.GET_LINE(v_file, v_line);
            UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Processando linha: ' || v_line);

            -- Se o arquivo CSV tiver cabeçalho, pular a linha do cabeçalho do CSV
            IF NOT l_header_read THEN
                l_header_read := TRUE;
                CONTINUE;
            END IF;

            -- Remover aspas simples da linha (se houver)
            v_line := REPLACE(v_line, '''', '');

            -- Extender a coleção para adicionar uma nova linha
            l_professors.EXTEND;

            -- Processar cada coluna da linha
            BEGIN
                -- CODPROFESSOR (Coluna 1)
                l_professors(l_professors.COUNT).CODPROFESSOR := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 1));

                -- NOMEPROF (Coluna 2)
                l_professors(l_professors.COUNT).NOMEPROF := REGEXP_SUBSTR(v_line, '[^;]+', 1, 2);

                -- DATNASC (Coluna 3) - Converter para o formato dd/mm/yy
                l_professors(l_professors.COUNT).DATNASC := TO_DATE(REGEXP_SUBSTR(v_line, '[^;]+', 1, 3), 'dd/mm/yy');

                -- CODGENERO (Coluna 4)
                l_professors(l_professors.COUNT).CODGENERO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 4));

                -- DATADMISSAO (Coluna 5) - Converter para o formato dd/mm/yy
                l_professors(l_professors.COUNT).DATADMISSAO := TO_DATE(REGEXP_SUBSTR(v_line, '[^;]+', 1, 5), 'dd/mm/yy');

                -- CODTITULACAO (Coluna 6)
                l_professors(l_professors.COUNT).CODTITULACAO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 6));

                -- CODDEPTO (Coluna 7)
                l_professors(l_professors.COUNT).CODDEPTO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 7));

                -- Logs para depuração
                UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - CODPROFESSOR: ' || l_professors(l_professors.COUNT).CODPROFESSOR);
                UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - NOMEPROF: ' || l_professors(l_professors.COUNT).NOMEPROF);
                UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - DATNASC: ' || TO_CHAR(l_professors(l_professors.COUNT).DATNASC, 'dd/mm/yy'));
                UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - DATADMISSAO: ' || TO_CHAR(l_professors(l_professors.COUNT).DATADMISSAO, 'dd/mm/yy'));
            EXCEPTION
                WHEN OTHERS THEN
                    UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Erro ao processar linha: ' || SQLERRM || ' Linha: ' || v_line);
                    l_professors(l_professors.COUNT).CODPROFESSOR := NULL;
                    l_professors(l_professors.COUNT).NOMEPROF := NULL;
                    l_professors(l_professors.COUNT).DATNASC := NULL;
                    l_professors(l_professors.COUNT).CODGENERO := NULL;
                    l_professors(l_professors.COUNT).DATADMISSAO := NULL;
                    l_professors(l_professors.COUNT).CODTITULACAO := NULL;
                    l_professors(l_professors.COUNT).CODDEPTO := NULL;
            END;

            -- Inserir lote de até 1000 linhas na tabela temporária
            IF l_professors.COUNT >= l_limit THEN
                FORALL i IN l_professors.FIRST..l_professors.LAST SAVE EXCEPTIONS
                    INSERT INTO APP_USER.TEMP_PROFESSOR VALUES l_professors(i);
                UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Lote inserido na tabela temporária.');
                l_professors.DELETE;
            END IF;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                EXIT;
            WHEN OTHERS THEN
                UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Erro ao processar linha: ' || SQLERRM);
        END;
    END LOOP;

    -- Inserir dados restantes na tabela temporária
    IF l_professors.COUNT > 0 THEN
        FORALL i IN l_professors.FIRST..l_professors.LAST SAVE EXCEPTIONS
            INSERT INTO APP_USER.TEMP_PROFESSOR VALUES l_professors(i);
        UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Dados restantes inseridos.');
    END IF;

    -- Fechar o arquivo CSV
    UTL_FILE.FCLOSE(v_file);

    -- Inserir dados da tabela temporária na tabela PROFESSOR
    INSERT INTO   APP_USER.PROFESSOR
    SELECT * FROM APP_USER.TEMP_PROFESSOR;

    -- Commit da transação
    COMMIT;
    UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Transação concluída.');

    -- Fechar o arquivo de log
    UTL_FILE.FCLOSE(v_log_file);
EXCEPTION
    WHEN OTHERS THEN
        -- Em caso de erro, fechar os arquivos e fazer rollback
        IF UTL_FILE.IS_OPEN(v_file) THEN
            UTL_FILE.FCLOSE(v_file);
        END IF;
        IF UTL_FILE.IS_OPEN(v_log_file) THEN
            UTL_FILE.PUT_LINE(v_log_file, TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS.FF') || ' - Erro: ' || SQLERRM);
            UTL_FILE.FCLOSE(v_log_file);
        END IF;
        ROLLBACK;
END;
/