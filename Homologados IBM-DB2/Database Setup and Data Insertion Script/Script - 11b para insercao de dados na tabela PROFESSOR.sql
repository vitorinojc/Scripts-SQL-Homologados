-- Conceder privilégio para criar diretórios a um usuário
GRANT CREATE ANY DIRECTORY TO C##T_TERNOITE;

-- Criação do diretório no Oracle
-- Substitua o caminho abaixo pelo caminho real no seu servidor
CREATE OR REPLACE DIRECTORY CSV_DIR AS 'C:\app\Vitorino\Oracle\21c\oradata\XE';

-- Conceder permissões ao usuário
GRANT READ ON DIRECTORY CSV_DIR TO C##T_TERNOITE;
GRANT WRITE ON DIRECTORY CSV_DIR TO C##T_TERNOITE; -- Apenas se for necessário escrever no diretório

-- Aumentar o tamanho do buffer de DBMS_OUTPUT para 1.000.000 bytes (1 MB)
BEGIN
    DBMS_OUTPUT.ENABLE(1000000);
END;
/

-- Verificar e criar a tabela temporária [TEMP_PROFESSOR] se não existir
BEGIN
    EXECUTE IMMEDIATE '
    BEGIN
        EXECUTE IMMEDIATE ''CREATE GLOBAL TEMPORARY TABLE C##T_TERNOITE.TEMP_PROFESSOR 
        (
            CODPROFESSOR    NUMBER,
            NOMEPROF        VARCHAR2(50),
            DATNASC         DATE,
            CODGENERO       NUMBER,
            DATADMISSAO     DATE,
            CODTITULACAO    NUMBER,
            CODDEPTO        NUMBER
        ) ON COMMIT DELETE ROWS'';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -955 THEN
                DBMS_OUTPUT.PUT_LINE(''Erro ao criar a tabela TEMP_PROFESSOR: '' || SQLERRM);
                RAISE;
            END IF;
    END;';
END;
/

DECLARE
    v_file UTL_FILE.FILE_TYPE;
    v_line VARCHAR2(32767);

    -- Definindo o tipo de coleção com índice PLS_INTEGER
    TYPE professor_tbl IS TABLE OF TEMP_PROFESSOR%ROWTYPE INDEX BY PLS_INTEGER;
    l_professors professor_tbl; -- Inicialização da coleção

    l_limit CONSTANT PLS_INTEGER := 1000;  -- Defina o tamanho do lote
    l_count PLS_INTEGER := 0;  -- Contador de linhas processadas
    l_header_read BOOLEAN := FALSE;  -- Flag para verificar se a linha de cabeçalho foi lida

BEGIN
    -- Limpar tabela temporária antes de começar
    EXECUTE IMMEDIATE 'DELETE FROM TEMP_PROFESSOR';

    -- Abrir o arquivo
    v_file := UTL_FILE.FOPEN('CSV_DIR', 'professor.csv', 'R');
    DBMS_OUTPUT.PUT_LINE('Arquivo aberto com sucesso.');
    
    -- Loop para ler o arquivo linha por linha do arquivo csv e gravá-lo na tabela temporária TEMP_PROFESSOR
    LOOP
        BEGIN
            -- Leia uma linha do arquivo
            UTL_FILE.GET_LINE(v_file, v_line);
            DBMS_OUTPUT.PUT_LINE('Conteúdo da linha: ' || v_line);  -- Debug

            -- Ignorar a linha de cabeçalho
            IF NOT l_header_read THEN
                l_header_read := TRUE;  -- Marcar que a linha de cabeçalho foi lida
                CONTINUE;  -- Pular para a próxima iteração do loop
            END IF;

            -- Divida a linha em colunas e insira na tabela temporária
            l_count := l_count + 1;
            l_professors(l_count).CODPROFESSOR := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 1));
            l_professors(l_count).NOMEPROF := REGEXP_SUBSTR(v_line, '[^;]+', 1, 2);

            -- Verificar se NOMEPROF é NULL
            IF l_professors(l_count).NOMEPROF IS NULL THEN
                DBMS_OUTPUT.PUT_LINE('Erro: NOMEPROF é NULL na linha: ' || v_line);
                RAISE_APPLICATION_ERROR(-20001, 'NOMEPROF não pode ser NULL. Linha: ' || v_line);
            END IF;

            l_professors(l_count).DATNASC := TO_DATE(REGEXP_SUBSTR(v_line, '[^;]+', 1, 3), 'DD/MM/YY');
            l_professors(l_count).CODGENERO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 4));
            l_professors(l_count).DATADMISSAO := TO_DATE(REGEXP_SUBSTR(v_line, '[^;]+', 1, 5), 'DD/MM/YY');
            l_professors(l_count).CODTITULACAO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 6));
            l_professors(l_count).CODDEPTO := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^;]+', 1, 7));

            -- Inserir os dados na tabela temporária em lotes
            IF l_count >= l_limit THEN
                FORALL i IN l_professors.FIRST..l_professors.LAST
                    INSERT INTO TEMP_PROFESSOR VALUES l_professors(i);
                l_professors.DELETE;
                l_count := 0; -- Resetar contador após inserção
                DBMS_OUTPUT.PUT_LINE('Lote inserido na tabela temporária.');
            END IF;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                EXIT;
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Erro ao processar linha: ' || SQLERRM || ' Linha: ' || v_line);
                RAISE;
        END;
    END LOOP;

    -- Inserir qualquer dado restante
    IF l_count > 0 THEN
        FORALL i IN l_professors.FIRST..l_professors.LAST
            INSERT INTO TEMP_PROFESSOR VALUES l_professors(i);
        DBMS_OUTPUT.PUT_LINE('Dados restantes inseridos na tabela temporária.');
    END IF;

    -- Fechar o arquivo
    UTL_FILE.FCLOSE(v_file);
    DBMS_OUTPUT.PUT_LINE('Arquivo fechado.');

    -- Agora você pode transferir os dados da tabela temporária para a tabela final
    INSERT INTO C##T_TERNOITE.PROFESSOR
    SELECT * FROM TEMP_PROFESSOR;

    -- Commit da transação
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transação commitada.'); 

EXCEPTION
    WHEN OTHERS THEN
        BEGIN
            UTL_FILE.FCLOSE(v_file);
        EXCEPTION
            WHEN OTHERS THEN
                NULL;  -- Ignorar falhas ao fechar o arquivo
        END;
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/