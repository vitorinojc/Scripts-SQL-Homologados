/*
    Script revisado e completo com todas as colunas/valores.
*/

-- Ajustar o buffer de DBMS_OUTPUT para o máximo permitido
BEGIN
  DBMS_OUTPUT.ENABLE(1000000);
END;
/

-- Configuração inicial: permissões e criação de diretório
BEGIN
  EXECUTE IMMEDIATE 'GRANT CREATE ANY DIRECTORY TO C##T_TERNOITE';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões de criação de diretórios: ' || SQLERRM);
END;
/

BEGIN
  EXECUTE IMMEDIATE 'CREATE OR REPLACE DIRECTORY CSV_DIR AS ''C:\app\Vitorino\Oracle\21c\oradata\XE''';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Diretório já existe ou erro ao criar diretório: ' || SQLERRM);
END;
/

BEGIN
  EXECUTE IMMEDIATE 'GRANT READ, WRITE ON DIRECTORY CSV_DIR TO C##T_TERNOITE';
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro ao conceder permissões de leitura/escrita: ' || SQLERRM);
END;
/

BEGIN
  BEGIN
    EXECUTE IMMEDIATE 'TRUNCATE TABLE C##T_TERNOITE.TEMP_ALUNO';
    DBMS_OUTPUT.PUT_LINE('Tabela TEMP_ALUNO truncada com sucesso.');
  EXCEPTION
    WHEN OTHERS THEN
      IF SQLCODE = -942 THEN 
        DBMS_OUTPUT.PUT_LINE('Tabela TEMP_ALUNO não existe, criando a tabela...');
        EXECUTE IMMEDIATE '
          CREATE GLOBAL TEMPORARY TABLE C##T_TERNOITE.TEMP_ALUNO (
				RA                 NUMBER(10)   	NOT NULL,
				NOMEALUNO          VARCHAR2(100) 	NOT NULL,
				CODCURSO           NUMBER(10)   	NOT NULL,
				CODGENERO          NUMBER(5)    	NOT NULL,
				CODECIVIL          NUMBER(5)    	NOT NULL,
				DATNASC            DATE    			NOT NULL,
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
				SITUACAO           VARCHAR2(11) 	NOT NULL
          ) ON COMMIT PRESERVE ROWS';
        DBMS_OUTPUT.PUT_LINE('Tabela TEMP_ALUNO criada com sucesso.');
      ELSE
        RAISE;
      END IF;
  END;
END;
/

-- Declarações para leitura e processamento de dados
DECLARE
    v_file_aluno      UTL_FILE.FILE_TYPE;
    v_log_file        UTL_FILE.FILE_TYPE;
    v_end_of_file     BOOLEAN := FALSE;
    v_line            VARCHAR2(32767);
    v_delimiter       VARCHAR2(1) := ';';
    v_has_header      BOOLEAN := TRUE;
    v_is_first_line   BOOLEAN := TRUE;

    TYPE t_data IS RECORD (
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
    );

    TYPE t_data_table IS TABLE OF t_data INDEX BY PLS_INTEGER;
    lineOFdata t_data_table;

    i PLS_INTEGER := 0;

BEGIN
    -- Abrir arquivos
    BEGIN
        v_file_aluno := UTL_FILE.FOPEN('CSV_DIR', 'ALUNO.csv', 'R');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao abrir o arquivo CSV: ' || SQLERRM);
            RETURN;
    END;

    BEGIN
        v_log_file := UTL_FILE.FOPEN('CSV_DIR', 'aluno.log', 'W');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao abrir o arquivo de log: ' || SQLERRM);
            RETURN;
    END;

    UTL_FILE.PUT_LINE(v_log_file, 'Início da execução do script.');

    -- Leitura e processamento
    WHILE NOT v_end_of_file LOOP
        BEGIN
            UTL_FILE.GET_LINE(v_file_aluno, v_line);

            -- Ignorar cabeçalho se necessário
            IF v_has_header AND v_is_first_line THEN
                v_is_first_line := FALSE;
                CONTINUE;
            END IF;

            i := i + 1;

            BEGIN
                -- Registrar a linha no log
                UTL_FILE.PUT_LINE(v_log_file, 'Linha ' || i || ': ' || v_line);

                -- Extração e validação de campos
				lineOFdata(i).RA := TO_NUMBER(NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 1), ''));
				lineOFdata(i).NOMEALUNO 	:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 2), '');
				lineOFdata(i).CODCURSO 		:= TO_NUMBER(NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 3), ''));
				lineOFdata(i).CODGENERO 	:= TO_NUMBER(NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 4), ''));
				lineOFdata(i).CODECIVIL 	:= TO_NUMBER(NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 5), ''));
				lineOFdata(i).DATNASC 		:= TO_DATE(NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 6), ''), 'DD/MM/RR');
				lineOFdata(i).LOGRADOURO 	:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 7), '');
				lineOFdata(i).ENDERECO 		:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 8), '');
				lineOFdata(i).NUMERO 		:= TO_NUMBER(NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 9), ''));

				lineOFdata(i).COMPLEMENTO := NVL(
					NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 10), ''),
					'Nada Consta'
				);

				lineOFdata(i).BAIRRO 		:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 11), '');
				lineOFdata(i).CIDADE 		:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 12), '');
				lineOFdata(i).UF 			:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 13), '');
				lineOFdata(i).REGIAO 		:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 14), '');
				lineOFdata(i).PAIS 			:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 15), '');
				lineOFdata(i).CEP 			:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 16), '');
				lineOFdata(i).EMAIL 		:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 17), '');
				lineOFdata(i).TELEFONE 		:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 18), '');
				lineOFdata(i).SITUACAO 		:= NULLIF(REGEXP_SUBSTR(v_line, '[^' || v_delimiter || ']+', 1, 19), '');
				

                -- Registrar os valores extraídos no log
                UTL_FILE.PUT_LINE(v_log_file, 'Valores extraídos:');
                UTL_FILE.PUT_LINE(v_log_file, '  RA: ' || NVL(TO_CHAR(lineOFdata(i).RA), 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  NOMEALUNO: ' || NVL(lineOFdata(i).NOMEALUNO, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  CODCURSO: ' || NVL(TO_CHAR(lineOFdata(i).CODCURSO), 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  CODGENERO: ' || NVL(TO_CHAR(lineOFdata(i).CODGENERO), 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  CODECIVIL: ' || NVL(TO_CHAR(lineOFdata(i).CODECIVIL), 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  DATNASC: ' || NVL(TO_CHAR(lineOFdata(i).DATNASC, 'DD/MM/YYYY'), 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  LOGRADOURO: ' || NVL(lineOFdata(i).LOGRADOURO, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  ENDERECO: ' || NVL(lineOFdata(i).ENDERECO, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  NUMERO: ' || NVL(TO_CHAR(lineOFdata(i).NUMERO), 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  COMPLEMENTO: ' || NVL(lineOFdata(i).COMPLEMENTO, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  BAIRRO: ' || NVL(lineOFdata(i).BAIRRO, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  CIDADE: ' || NVL(lineOFdata(i).CIDADE, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  UF: ' || NVL(lineOFdata(i).UF, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  REGIAO: ' || NVL(lineOFdata(i).REGIAO, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  PAIS: ' || NVL(lineOFdata(i).PAIS, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  CEP: ' || NVL(lineOFdata(i).CEP, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  EMAIL: ' || NVL(lineOFdata(i).EMAIL, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  TELEFONE: ' || NVL(lineOFdata(i).TELEFONE, 'NULL'));
                UTL_FILE.PUT_LINE(v_log_file, '  SITUACAO: ' || NVL(lineOFdata(i).SITUACAO, 'NULL'));

                -- Verificação de campos obrigatórios
                IF lineOFdata(i).CODECIVIL IS NULL THEN
                    UTL_FILE.PUT_LINE(v_log_file, 'Erro: Campo CODECIVIL ausente ou inválido na linha ' || i);
                    CONTINUE;
                END IF;

                INSERT INTO C##T_TERNOITE.TEMP_ALUNO VALUES lineOFdata(i);
                UTL_FILE.PUT_LINE(v_log_file, 'Linha ' || i || ' inserida com sucesso.');
            EXCEPTION
                WHEN OTHERS THEN
                    UTL_FILE.PUT_LINE(v_log_file, 'Erro ao processar linha ' || i || ': ' || SQLERRM || '. Linha: ' || v_line);
            END;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_end_of_file := TRUE;
            WHEN OTHERS THEN
                UTL_FILE.PUT_LINE(v_log_file, 'Erro inesperado na linha ' || i || ': ' || SQLERRM || '. Linha: ' || v_line);
        END;
    END LOOP;

    -- Inserir dados na tabela final
    BEGIN
        INSERT INTO C##T_TERNOITE.ALUNO
        SELECT * FROM C##T_TERNOITE.TEMP_ALUNO;
        UTL_FILE.PUT_LINE(v_log_file, 'Dados inseridos na tabela ALUNO.');
    EXCEPTION
        WHEN OTHERS THEN
            UTL_FILE.PUT_LINE(v_log_file, 'Erro ao inserir na tabela ALUNO: ' || SQLERRM);
    END;

    -- Fechar arquivos
    BEGIN
        UTL_FILE.FCLOSE(v_file_aluno);
        UTL_FILE.FCLOSE(v_log_file);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Erro ao fechar arquivos: ' || SQLERRM);
    END;

EXCEPTION
    WHEN OTHERS THEN
        UTL_FILE.PUT_LINE(v_log_file, 'Erro inesperado: ' || SQLERRM || '. Código de erro: ' || SQLCODE);
END;
/