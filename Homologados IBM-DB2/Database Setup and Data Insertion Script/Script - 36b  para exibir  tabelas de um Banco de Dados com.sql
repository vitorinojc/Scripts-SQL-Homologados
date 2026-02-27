/*
 =====================================================================================
 Nome do Script           : db2_Statical.sql
 Autor do Script          : [Seu Nome/Nome da Instituição]
 Data de Criação          : 2025-07-03
 Data da Última Alteração : 2025-07-19
 SGBD                     : IBM DB2
 Versão do SGBD           : DB2 Community Edition 11.5+

 Dependências:
 - Sistemas Operacionais  : Linux (RHEL, SLES), Windows Server, AIX
 - Arquitetura de CPU     : x86-64 (Linux/Windows), POWER (AIX)
 - Requisitos mínimos     : 2 CPUs virtuais, 4 GB RAM, 2 GB de disco
 - Privilégios necessários: SELECT nas views SYSCAT.TABLES e SYSCAT.INDEXES

 Objetivo:
			Exibir tabelas de um schema com estimativa de número de linhas e índice associado.
			Utiliza CTEs (Common Table Expressions) para modularizar a consulta.
			Estas informações são extraidas das Views do Catálogo de dados

			Nesta solução, utilizamos uma CTE que é a sigla para Common Table Expression,
			é um recurso disponível em SQL que permite criar uma tabela temporária 
			dentro de uma consulta. A principal diferença entre uma CTE e uma tabela 
			comum é que a CTE não é armazenada fisicamente no banco de dados. Em vez 
			disso, ela é criada dinamicamente toda vez que a consulta que a utiliza é 
			executada.

			As CTEs são uma alternativa às subconsultas (também conhecidas como 
			"subqueries"), que são consultas aninhadas dentro de outras consultas SQL. 
			As subconsultas podem ser difíceis de entender e manter,especialmente quando
			elas precisam ser reutilizadas em várias partes do seu código. 
			As CTEs resolvem esse problema, permitindo que você defina uma consulta 
			auxiliar em uma CTE e, em seguida, a use em outras partes da sua consulta 
			principal.
			
			Nota sobre CTE (Common Table Expression):
         	CTE é uma expressão de tabela comum, introduzida com a palavra-chave `WITH`.
         	Permite criar subconsultas nomeadas e reutilizáveis, facilitando a legibilidade
			e a manutenção de consultas complexas.
         	Cada CTE pode ser referenciada na consulta principal ou em outras CTEs 
			subsequentes, promovendo modularidade no código.
 Notas:
    - A coluna CARD (SYSCAT.TABLES) contém a estimativa de linhas, baseada na última coleta
      de estatísticas (RUNSTATS). 
    - Para obter valores exatos, seria necessário usar COUNT(*) diretamente nas tabelas.
    - A linha final com "TOTAL" resume todas as linhas/páginas do schema.

 =====================================================================================
*/

WITH 
-- CTE 1 schema_tables: Lista as tabelas do schema, com estatísticas de linhas e alocação de páginas
schema_tables AS (
    SELECT 
        TABSCHEMA        AS schema_name,        -- Nome do schema da tabela
        TABNAME          AS table_name,         -- Nome da tabela
        CARD             AS num_rows,           -- Estimativa de número de linhas (baseada em estatísticas)
        NPAGES           AS pages_allocated     -- Número de páginas alocadas no disco para a tabela
    FROM 
        SYSCAT.TABLES                           -- View de catálogo com informações sobre as tabelas
    WHERE 
        TABSCHEMA = 'AULADB'                    -- Filtra apenas objetos do schema 'AULADB'
        AND TYPE = 'T'                          -- Considera apenas tabelas (ignora views, aliases etc.)
),

-- CTE 2 table_indexes: Lista os índices das tabelas no schema, com tipo de unicidade
table_indexes AS (
    SELECT 
        TABSCHEMA       AS schema_name,         -- Nome do schema da tabela associada
        TABNAME         AS table_name,          -- Nome da tabela
        INDNAME         AS index_name,          -- Nome do índice
        UNIQUERULE      AS uniqueness           -- Tipo de índice: 'U' = único, 'D' = duplicados permitidos
    FROM 
        SYSCAT.INDEXES                          -- View de catálogo com informações sobre índices
    WHERE 
        TABSCHEMA = 'AULADB'                    -- Mesmo filtro de schema
),

-- CTE 3 totals: Cria uma linha de totalização com a soma de linhas e páginas de todas as tabelas
totals AS (
    SELECT 
        'TOTAL'                          AS schema_name,        -- Marcador fixo para indicar total
        ''                               AS table_name,         -- Coluna vazia para manter a estrutura
        SUM(num_rows)                    AS num_rows,           -- Soma total estimada de linhas
        SUM(pages_allocated)             AS pages_allocated,    -- Soma total de páginas alocadas
        CAST(NULL AS VARCHAR(128))       AS index_name,         -- Índice nulo na linha de total (tipado para evitar erro)
        CAST(NULL AS CHAR(1))            AS uniqueness           -- Unicidade nula (também tipado)
    FROM 
        schema_tables                                         -- Usa dados da primeira CTE
)

-- Consulta principal: exibe estatísticas das tabelas com informações dos índices associados
SELECT 
    T.schema_name       AS "Nome do Schema",         -- Nome do schema
    T.table_name        AS "Nome da Tabela",         -- Nome da tabela
    T.num_rows          AS "Estimativa de Linhas",   -- Número estimado de linhas
    T.pages_allocated   AS "Páginas Alocadas",       -- Quantidade de páginas ocupadas
    I.index_name        AS "Nome do Índice",         -- Nome do índice associado, se houver
    I.uniqueness        AS "Unicidade do Índice"     -- Regra de unicidade (U/D)
FROM 
    schema_tables T
LEFT JOIN 
    table_indexes I
    ON T.table_name = I.table_name 
    AND T.schema_name = I.schema_name               -- Junção por nome de tabela e schema

-- Adiciona uma linha ao final com os totais agregados
UNION ALL

SELECT 
    schema_name         AS "Nome do Schema",         -- Literal 'TOTAL'
    table_name          AS "Nome da Tabela",         -- Vazio
    num_rows            AS "Estimativa de Linhas",   -- Soma de linhas
    pages_allocated     AS "Páginas Alocadas",       -- Soma de páginas
    index_name          AS "Nome do Índice",         -- NULL
    uniqueness          AS "Unicidade do Índice"     -- NULL
FROM 
    totals

-- Ordena o resultado final por schema e nome da tabela (TOTAL ficará por último)
ORDER BY 
    "Nome do Schema", "Nome da Tabela";

-- Fim do script