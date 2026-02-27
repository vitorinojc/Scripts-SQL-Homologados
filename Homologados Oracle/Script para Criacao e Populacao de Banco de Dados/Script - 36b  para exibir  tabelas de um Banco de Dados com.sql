/*  
    Nome do Script     : Consultar_Tabelas_Estatisticas.sql
    Data de Criação    : 25/01/2025
    Objetivo           : Exibir todas as tabelas e respectivas informações, como número de linhas, blocos ocupados, estatísticas e índices associados, do esquema especificado.
                         As informações são extraídas diretamente das views do catálogo de dados do Oracle.
    SGBD               : Oracle Database
    Versão do SGBD     : 19c ou superior (com suporte à CTE)
    Sistema Operacional: Windows Server 2019
    Versão do SO       : 10.0.17763
    Processador        : Intel Xeon E5-2690 v4

    Nota sobre CTE (Common Table Expression):
        - CTE é uma expressão de tabela comum, introduzida com a palavra-chave `WITH`.
        - Permite criar subconsultas nomeadas e reutilizáveis, facilitando a legibilidade
        e a manutenção de consultas complexas.
        - Cada CTE pode ser referenciada na consulta principal ou em outras CTEs 
		subsequentes, promovendo modularidade no código.
*/
WITH 
    -- CTE para tabelas no schema especificado
    schema_tables AS 
	(
        SELECT 
            owner,                  -- Proprietário (schema) da tabela
            table_name,             -- Nome da tabela
            num_rows,               -- Número estimado de linhas na tabela (estatísticas coletadas)
            blocks                  -- Blocos ocupados no disco
        FROM 
            all_tables              -- View que contém informações sobre tabelas acessíveis ao usuário
        WHERE 
            owner = 'C##T_TERNOITE' -- Filtra tabelas pertencentes ao schema especificado
    ),
    -- CTE para índices associados às tabelas
    table_indexes AS 
	(
        SELECT 
            table_owner,            -- Proprietário (schema) do índice
            table_name,             -- Nome da tabela associada ao índice
            index_name,             -- Nome do índice
            uniqueness              -- Indica se o índice é único (UNIQUE) ou não (NONUNIQUE)
        FROM 
            all_indexes             -- View que contém informações sobre índices acessíveis ao usuário
        WHERE 
            table_owner = 'C##T_TERNOITE' -- Filtra índices pertencentes ao schema especificado
    ),
    -- CTE para estatísticas das tabelas
    table_statistics AS 
	(
        SELECT 
            owner,                  -- Proprietário (schema) da tabela
            table_name,             -- Nome da tabela
            last_analyzed           -- Última data em que as estatísticas foram coletadas
        FROM 
            all_tab_statistics      -- View que contém informações sobre estatísticas de tabelas
        WHERE 
            owner = 'C##T_TERNOITE' -- Filtra estatísticas pertencentes ao schema especificado
    )
-- Consulta final combinando as CTEs
SELECT 
    t.owner,                        -- Proprietário da tabela
    t.table_name,                   -- Nome da tabela
    t.num_rows,                     -- Número estimado de linhas na tabela
    t.blocks,                       -- Blocos ocupados no disco
    s.last_analyzed,                -- Última data de análise das estatísticas
    i.index_name,                   -- Nome do índice associado
    i.uniqueness                    -- Se o índice é único ou não
FROM 
    schema_tables t                 -- CTE que contém as tabelas
    LEFT JOIN table_indexes i       -- Junção com a CTE de índices
         ON t.table_name = i.table_name AND t.owner = i.table_owner
    LEFT JOIN table_statistics s    -- Junção com a CTE de estatísticas
         ON t.table_name = s.table_name AND t.owner = s.owner
ORDER BY 
    t.table_name;                   -- Ordena os resultados pelo nome da tabela