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
SET SERVEROUTPUT ON;

-- Declaração de um bloco PL/SQL
DECLARE
    -- Variável que armazenará o nome do schema (proprietário) das tabelas a 
	-- serem consultadas.
    v_owner VARCHAR2(30) := 'C##T_TERNOITE';  -- Substitua pelo schema desejado, 
	-- se necessário.
BEGIN
    -- Habilita a saída de resultados para que os dados sejam exibidos através do
    -- DBMS_OUTPUT
    DBMS_OUTPUT.ENABLE;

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
            RPAD(owner, 20) 	 AS "Proprietário",  
		-- Alinha o nome da tabela com 20 caracteres.
            RPAD(table_name, 20) AS "Tabela",   
		-- Alinha o número de linhas à direita com 10 dígitos.
            LPAD(num_rows, 10) 	 AS "Linhas"      
        FROM all_tables
        -- A consulta filtra as tabelas pertencentes ao schema armazenado na 
		-- variável `v_owner`.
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
                             ' | Tabela: ' 	  || rec."Tabela" || 
                             ' | Linhas: '    || rec."Linhas");
    END LOOP; -- Fim do laço FOR
END;
/ 
-- Fim do bloco PL/SQL
