/*
    Cursos       :
                 
    Objetivo    : Inserir um grupo de tuplas no banco de dados criado
                  em sala, na tabela DISCIPLINA 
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

-- Ajustar o buffer de DBMS_OUTPUT para 1 MB
BEGIN
  DBMS_OUTPUT.ENABLE(1000000);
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

-- Verificar se a tabela temporária TEMP_DISCIPLINA existe
BEGIN
  EXECUTE IMMEDIATE 'SELECT 1 FROM C##T_TERNOITE.TEMP_DISCIPLINA WHERE ROWNUM = 1';
  -- Se chegar aqui, a tabela existe, então limpar os dados
  EXECUTE IMMEDIATE 'TRUNCATE TABLE C##T_TERNOITE.TEMP_DISCIPLINA';
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    NULL; -- Nada para fazer, pois a tabela existe e foi truncada
  WHEN OTHERS THEN
    -- Tabela não existe, criar a tabela temporária
    EXECUTE IMMEDIATE 'CREATE GLOBAL TEMPORARY TABLE C##T_TERNOITE.TEMP_DISCIPLINA (
      CODDISCIPLINA   NUMBER(10) 	NOT NULL,
      CHAVEDISCIPLINA VARCHAR2(17) 	NOT NULL,
      CODCURSO        NUMBER(10) 	NOT NULL,
      CODDEPTO        NUMBER(10) 	NOT NULL,
      NOMEDISCIPLINA  VARCHAR2(80) 	NOT NULL,
      SERIECURSO      NUMBER(3) 	NOT NULL
    ) ON COMMIT PRESERVE ROWS';
    DBMS_OUTPUT.PUT_LINE('Tabela TEMP_DISCIPLINA criada com sucesso.');
END;
/
--
-- Inicio do processo de leitura do arquivo disciplina.csv;
-- Importação das linhas do arquivo para a tabela TEMP_DISCIPLINA
-- INSERT de todas as linhas da tabela tabela TEMP_DISCIPLINA para
-- a tabela DISCIPLINA.
--
DECLARE
	-- Declaração de todas as váriaveis
    v_file UTL_FILE.FILE_TYPE;
    v_line VARCHAR2(4000);
    v_data C##T_TERNOITE.TEMP_DISCIPLINA%ROWTYPE;  -- Certifique-se de usar o nome do esquema correto
    v_delimiter CHAR(1) := ';';
    v_log_file UTL_FILE.FILE_TYPE;
    v_end_of_file BOOLEAN := FALSE; -- Flag para controle de final de arquivo

    -- Tipos e tabelas para Bulk Collect
    TYPE disciplina_rec IS RECORD (
        CODDISCIPLINA   C##T_TERNOITE.TEMP_DISCIPLINA.CODDISCIPLINA%TYPE,
        CHAVEDISCIPLINA C##T_TERNOITE.TEMP_DISCIPLINA.CHAVEDISCIPLINA%TYPE,
        CODCURSO        C##T_TERNOITE.TEMP_DISCIPLINA.CODCURSO%TYPE,
        CODDEPTO        C##T_TERNOITE.TEMP_DISCIPLINA.CODDEPTO%TYPE,
        NOMEDISCIPLINA  C##T_TERNOITE.TEMP_DISCIPLINA.NOMEDISCIPLINA%TYPE,
        SERIECURSO      C##T_TERNOITE.TEMP_DISCIPLINA.SERIECURSO%TYPE
    );
    
    TYPE disciplina_tbl IS TABLE OF disciplina_rec;
    l_data disciplina_tbl;

BEGIN
    -- Abre o arquivo CSV
    v_file := UTL_FILE.FOPEN('CSV_DIR', 'DISCIPLINA.csv', 'R');
    -- Abre o arquivo de log
    v_log_file := UTL_FILE.FOPEN('CSV_DIR', 'disciplina.log', 'W');

    -- Grava no log o início da leitura
    UTL_FILE.PUT_LINE(v_log_file, 'Início da execução do script.');

    -- Ler cada linha do arquivo e tentar inserir na tabela temporária
    WHILE NOT v_end_of_file LOOP
        BEGIN
            UTL_FILE.GET_LINE(v_file, v_line);
            -- Verifica se a leitura da linha foi bem-sucedida
            IF UTL_FILE.IS_OPEN(v_file) THEN
                -- Grava no log a linha lida
                UTL_FILE.PUT_LINE(v_log_file, 'Linha lida: ' || v_line);

                -- Parse da linha (considera que o arquivo CSV tem o formato adequado)
				-- Faz a leitura de campo a campo do arquivo disciplina.csv
                v_data.CODDISCIPLINA   := TO_NUMBER(REGEXP_SUBSTR(v_line, '^[^'||v_delimiter||']+'));
                v_data.CHAVEDISCIPLINA := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 2);
                v_data.CODCURSO        := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 3));
                v_data.CODDEPTO        := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 4));
                v_data.NOMEDISCIPLINA  := REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 5);
                v_data.SERIECURSO      := TO_NUMBER(REGEXP_SUBSTR(v_line, '[^'||v_delimiter||']+', 1, 6));

                -- Grava no log os valores extraídos
                UTL_FILE.PUT_LINE(v_log_file, 'Valores extraídos: ' ||
                    'CODDISCIPLINA	=' || v_data.CODDISCIPLINA || ', ' ||
                    'CHAVEDISCIPLINA=' || v_data.CHAVEDISCIPLINA || ', ' ||
                    'CODCURSO		=' || v_data.CODCURSO || ', ' ||
                    'CODDEPTO		=' || v_data.CODDEPTO || ', ' ||
                    'NOMEDISCIPLINA	=' || v_data.NOMEDISCIPLINA || ', ' ||
                    'SERIECURSO		=' || v_data.SERIECURSO);

                -- Inserir dados na tabela temporária
                INSERT INTO C##T_TERNOITE.TEMP_DISCIPLINA 
                (
                    CODDISCIPLINA,
                    CHAVEDISCIPLINA,
                    CODCURSO,
                    CODDEPTO,
                    NOMEDISCIPLINA,
                    SERIECURSO
                ) 
                VALUES 
                (
                    v_data.CODDISCIPLINA,
                    v_data.CHAVEDISCIPLINA,
                    v_data.CODCURSO,
                    v_data.CODDEPTO,
                    v_data.NOMEDISCIPLINA,
                    v_data.SERIECURSO
                );
                
            ELSE
                v_end_of_file := TRUE;
            END IF;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_end_of_file := TRUE;
            WHEN OTHERS THEN
                -- Grava no log o erro e a linha que causou o erro
                UTL_FILE.PUT_LINE(v_log_file, 'Erro ao processar linha: ' || SQLERRM);
                UTL_FILE.PUT_LINE(v_log_file, 'Linha que causou o erro: ' || v_line);
        END;
    END LOOP;

    -- Fecha o arquivo CSV
    UTL_FILE.FCLOSE(v_file);

    -- Grava no log o início da transferência para a tabela DISCIPLINA
    UTL_FILE.PUT_LINE(v_log_file, 'Início da transferência para a tabela DISCIPLINA.');

    -- Transferir dados da tabela temporária para a tabela DISCIPLINA
    BEGIN
        -- Carregar dados da tabela temporária
        SELECT CODDISCIPLINA, CHAVEDISCIPLINA, CODCURSO, CODDEPTO, NOMEDISCIPLINA, SERIECURSO
        BULK COLLECT INTO l_data
        FROM C##T_TERNOITE.TEMP_DISCIPLINA;

        -- Inserir dados na tabela DISCIPLINA
        FORALL i IN INDICES OF l_data
            INSERT INTO C##T_TERNOITE.DISCIPLINA 
            (
                CODDISCIPLINA,
                CHAVEDISCIPLINA,
                CODCURSO,
                CODDEPTO,
                NOMEDISCIPLINA,
                SERIECURSO
            )
            VALUES 
            (
                l_data(i).CODDISCIPLINA,
                l_data(i).CHAVEDISCIPLINA,
                l_data(i).CODCURSO,
                l_data(i).CODDEPTO,
                l_data(i).NOMEDISCIPLINA,
                l_data(i).SERIECURSO
            );

        -- Grava no log o número de linhas carregadas
        UTL_FILE.PUT_LINE(v_log_file, 'Número de linhas carregadas na tabela DISCIPLINA: ' || SQL%ROWCOUNT);

    EXCEPTION
        WHEN OTHERS THEN
            -- Grava no log o erro durante a transferência
            UTL_FILE.PUT_LINE(v_log_file, 'Erro durante o carregamento de dados para a tabela DISCIPLINA: ' || SQLERRM);
    END;

    -- Fecha o arquivo de log
    UTL_FILE.FCLOSE(v_log_file);

    DBMS_OUTPUT.PUT_LINE('Processo concluído com sucesso. Verifique o log para detalhes.');

EXCEPTION
    WHEN OTHERS THEN
        -- Em caso de erro, garantir que os arquivos sejam fechados
        BEGIN
            IF UTL_FILE.IS_OPEN(v_file) THEN
                UTL_FILE.FCLOSE(v_file);
            END IF;
            IF UTL_FILE.IS_OPEN(v_log_file) THEN
                UTL_FILE.FCLOSE(v_log_file);
            END IF;
        EXCEPTION
            WHEN OTHERS THEN
                NULL; -- Ignorar erros ao tentar fechar arquivos
        END;
        DBMS_OUTPUT.PUT_LINE('Erro durante a execução do script: ' || SQLERRM);
END;
/