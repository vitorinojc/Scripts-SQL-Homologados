/* 
   Cursos	     : 
    Disciplina   : Banco de Dados
    Data		 : 
    Objetivo	 : Exercitar comandos DML.
                   Neste script veremos a sintaxe geral para inserir linhas 
				   (tuplas) em uma tabela no Banco de Dados, utilizando 
				   subqueries e junções explicitas.
    Justificativa para usar Junções Explicitas em vez de Implicitas.
	
	Legibilidade: Com JOIN, a intenção da junção entre as tabelas é mais clara.

	Manutenção	: Com o aumento de complexidade, junções explícitas são mais 
	fáceis de entender e manter.

	Evitar erros: As junções implícitas podem confundir-se com filtros adicionais 
	na cláusula WHERE, levando a resultados incorretos ou difíceis de rastrear.

	Compatibilidade: As junções explícitas seguem o padrão ANSI SQL de 1989, o que
	as torna mais portáveis e compatíveis entre diferentes bancos de dados.
	Embora as junções implícitas ainda funcionem, o uso de junções explícitas é 
	uma prática moderna e mais robusta em termos de desempenho e manutenção.
    **Desempenho** a diferença de desempenho só será percebida em junções com tabelas
	com mais de 100 mil linhas/tuplas
----------------------------------------------------------------------------------------------  
                                        Sintaxe para Oracle
----------------------------------------------------------------------------------------------	
*/
-- Testar se a tabela existe.
DECLARE
    -- Variáveis para armazenar o nome do esquema e da tabela
    v_schema_name VARCHAR2(30) := 'C##T_TERNOITE';  -- Substitua pelo nome do esquema
    v_table_name  VARCHAR2(30) := 'HISTORICO0224';  -- Substitua pelo nome da tabela
    v_table_exists NUMBER;
BEGIN
    -- Verificar se a tabela existe
    SELECT COUNT(*)
    INTO v_table_exists
    FROM all_tables
    WHERE owner = UPPER(v_schema_name)
      AND table_name = UPPER(v_table_name);

    -- Se a tabela existir, excluí-la
    IF v_table_exists > 0 THEN
        EXECUTE IMMEDIATE 'DROP TABLE ' || v_schema_name || '.' || v_table_name;
        DBMS_OUTPUT.PUT_LINE('Tabela ' || v_schema_name || '.' || v_table_name || ' excluída.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Tabela ' || v_schema_name || '.' || v_table_name || ' não encontrada.');
    END IF;

    -- Criar a tabela
    EXECUTE IMMEDIATE '
	--
	-- Criação de uma nova tabela
	--
	CREATE TABLE ' || v_schema_name || '.' || v_table_name || '
		(
			ra               NUMBER           NOT NULL,
			nomealuno        VARCHAR2(100)    NOT NULL,
			nomedisciplina   VARCHAR2(80)     NOT NULL,
			mediabimestral   NUMBER(5,2)      NOT NULL
		)';

	DBMS_OUTPUT.PUT_LINE('Tabela ' || v_schema_name || '.' || v_table_name || ' criada.');
EXCEPTION
	WHEN OTHERS THEN
		DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/
-- Inserir os dados na nova tabela utilizando um SELECT
-- O resultado da consulta abaixo (Linhas 32 a 45 será inserida na tabela recem criada
BEGIN
    EXECUTE IMMEDIATE '
    INSERT INTO ' || v_schema_name || '.' || v_table_name || ' (ra, nomealuno, nomedisciplina, mediabimestral)
    SELECT  A.ra, 
            A.nomealuno, 
            D.nomedisciplina, 
           (0.40 * NVL(B.notan1, 0) + 0.60 * (0.90 * NVL(B.notan2, 0) + NVL(B.notaaps, 0))) AS mediabimestral
    FROM ' || v_schema_name || '.ALUNO A
    JOIN ' || v_schema_name || '.BOLETIM B ON B.ra = A.ra
    JOIN ' || v_schema_name || '.DISCIPLINA D ON B.coddisciplina = D.coddisciplina
    JOIN ' || v_schema_name || '.CURSO C ON A.codcurso = C.codcurso
    WHERE A.codcurso = 120
    ORDER BY D.nomedisciplina
    ';

    DBMS_OUTPUT.PUT_LINE('Dados inseridos na tabela ' || v_schema_name || '.' || v_table_name || '.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/
