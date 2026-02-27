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
 - Privilégios necessários: Conexão ao banco de dados e permissão de SELECT na view
                            SYSCAT.TABLES
 Objetivo:
			Exibir todas as tabelas e respectivos numero de linhas de um BANCO DE DADOS
			com a totalizaçao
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
 */
 -- Na próxima linha a cláusula WITH permite criar uma CTE com o nome 'LinhasxTabela'
 Exibir todas as tabelas de um banco de dados com o número de linhas (estatísticas).
 A informação de cardinalidade (CARD) é extraída da view de catálogo SYSCAT.TABLES.

 Nota:
 A coluna CARD representa uma estimativa de linhas com base nas estatísticas atualizadas.
 Para números exatos, é necessário executar COUNT(*) por tabela.
 =====================================================================================
*/

-- A CTE 'LinhasxTabela' reúne as tabelas do schema com estimativa de número de linhas
WITH LinhasxTabela AS (
    SELECT 
        TAB.TABSCHEMA         AS "Esquema Proprietario",
        TAB.TABNAME           AS "Nome da Tabela",
        COALESCE(TAB.CARD, 0) AS "Numero de Linhas"
    FROM SYSCAT.TABLES TAB
    WHERE TAB.TYPE = 'T'  -- Apenas tabelas
      AND TAB.OWNERTYPE = 'U'  -- Apenas de usuários
),

-- CTE com marcação para ordenação posterior
TabelaComOrdenacao AS (
    SELECT 
        "Esquema Proprietario",
        "Nome da Tabela",
        "Numero de Linhas",
        1 AS Ordem
    FROM LinhasxTabela

    UNION ALL

    SELECT 
        'Total' AS "Esquema Proprietario",
        ''      AS "Nome da Tabela",
        SUM("Numero de Linhas") AS "Numero de Linhas",
        2 AS Ordem
    FROM LinhasxTabela
)

-- Exibe o resultado com total na última linha
SELECT 
    "Esquema Proprietario",
    "Nome da Tabela",
    "Numero de Linhas"
FROM TabelaComOrdenacao
ORDER BY Ordem, "Esquema Proprietario", "Nome da Tabela"
;