/* 
   
    Cursos  : 
    Disciplina : Banco de Dados
    Objetivo   : Exibir estatísticas de todas as tabelas do banco de dados definido
    Data       : 25/04/2023
    Atualização: 02/10/2023
    Conversão para Oracle em 2024
    Requisitos para rodar este Script
    *
    1. Defina qual será a conexão alvo (schema) para executar a consulta
 ================================================================================================
*/
-- Ativando a saída de resultados no Oracle
-- O comando SET SERVEROUTPUT ON permite que o DBMS_OUTPUT exiba o resultado na 
-- tela.
SET SERVEROUTPUT ON SIZE 1000000;
DECLARE
    -- Variável que armazenará o nome do schema (proprietário) das tabelas a 
	-- serem consultadas.
    v_owner VARCHAR2(30) := 'NOVOUSUARIO'; -- Altere para o schema desejado
    v_count NUMBER := 0;
    v_total_rows NUMBER := 0;
BEGIN
    -- Habilita a saída de resultados para que os dados sejam exibidos através do
    -- DBMS_OUTPUT
    DBMS_OUTPUT.ENABLE;
    
    -- Verifica quantas tabelas existem no schema e armazena o total na variável v_count
    SELECT COUNT(*) INTO v_count
    -- all_tables é uma view do dicionário de dados do Oracle database	
    FROM all_tables    
    -- owner é uma coluna da view all_tables que corresponde ao schema do database	
    WHERE owner = v_owner;
    -- Montando o cabeçalho do relatório
    DBMS_OUTPUT.PUT_LINE('=== ESTATÍSTICAS DAS TABELAS DO SCHEMA ' || v_owner || ' ===');
    DBMS_OUTPUT.PUT_LINE('Total de tabelas: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('---------------------------------------------');
    -- Laço de repetição que percorre o resultado da consulta a seguir.
    -- O cursor implícito FOR rec IN executa a consulta e itera sobre o conjunto 
	-- de resultados.
	-- rec é um registro temporário que contem o resultado de cada linha SELECT
	-- existe enquanto o bloco PL/SQL é executado.
    FOR rec IN 
	(
        /* Seleção das informações da tabela `all_tables` que é parte do dicionário
           de dados do Oracle, e armazena informações sobre todas as tabelas 
		   acessíveis no banco.
           As funções RPAD e LPAD são usadas para garantir alinhamento na saída:
           RPAD preenche a string à direita com espaços (para texto como nome de 
		   proprietário e tabela).
		   LPAD preenche à esquerda (útil para alinhar números à direita).
        */
        SELECT 
		-- Alinha o nome do schema (proprietário) com 20 caracteres.
            RPAD(owner, 20) 			AS "Proprietário",
		-- Alinha o nome da tabela com 30 caracteres.			
            RPAD(table_name, 30) 		AS "Tabela",
		-- Alinha o número de linhas à direita com 10 dígitos.			
            LPAD(NVL(num_rows,0), 10)	AS "Linhas"
        FROM all_tables
        WHERE owner = v_owner
        -- Ordena os resultados pelo nome da tabela para garantir que a saída 
		-- seja organizada.		
        ORDER BY table_name
    ) LOOP
        -- A cada iteração do laço, a função DBMS_OUTPUT.PUT_LINE imprime os 
		-- valores concatenados.
        -- O resultado é formatado para que cada linha da saída tenha o seguinte 
		-- formato:
        -- "Proprietário: NOME_DO_SCHEMA | Tabela: NOME_DA_TABELA | Linhas: NUMERO_DE_LINHAS"	
        DBMS_OUTPUT.PUT_LINE('Proprietário: ' || rec."Proprietário" || 
                           ' | Tabela: ' || rec."Tabela" || 
                           ' | Linhas: ' || rec."Linhas");
                           
        -- Soma o número de linhas de cada tabela ao total
        v_total_rows := v_total_rows + NVL(TO_NUMBER(rec."Linhas"), 0);
    END LOOP;
    
    -- Exibe o total consolidado
    DBMS_OUTPUT.PUT_LINE('---------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('TOTAL DE LINHAS EM TODAS AS TABELAS: ' || 
                         LPAD(v_total_rows, 10));
    DBMS_OUTPUT.PUT_LINE('=============================================');
    
    -- Mensagem alternativa caso não encontre tabelas
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nenhuma tabela encontrada. Verifique:');
        DBMS_OUTPUT.PUT_LINE('1. O nome do schema está correto?');
        DBMS_OUTPUT.PUT_LINE('2. Você tem privilégios sobre este schema?');
        DBMS_OUTPUT.PUT_LINE('3. O schema realmente contém tabelas?');
    END IF;
END;
/