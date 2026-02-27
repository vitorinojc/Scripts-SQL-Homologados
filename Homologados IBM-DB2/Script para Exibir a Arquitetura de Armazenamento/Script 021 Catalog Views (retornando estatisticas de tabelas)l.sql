/*
 * =====================================================================================
 * Nome do Script            : db2_Statistical_Report.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-18
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas Operacionais   : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador             : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de Núcleos: 2 CPUs virtuais.
 * - Memória RAM Mínima      : 4 GB.
 * - Espaço em Disco         : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios             : Conexão com o banco de dados e SELECT nas visões SYSCAT.TABLES, SYSCAT.TABLESPACES e SYSIBMADM.TBSP_UTILIZATION.
 *
 * O que são Tabelas?
 * -------------------------------------------------------------------------------------
 * Tabelas são estruturas que armazenam dados no banco de dados. Cada tabela 
 * consiste em linhas (tuplas) e colunas (atributos). O tamanho da tabela é importante 
 * para a gestão de armazenamento e performance do banco de dados.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query fornece informações sobre todas as tabelas de um banco de dados, incluindo 
 * o número de linhas, tamanho total em MiB, espaço utilizado e espaço não utilizado.
 *
 * Resultado:
 * - Schema					: O nome do esquema ao qual a tabela pertence.
 * - Nome da Tabela			: O nome da tabela.
 * - Numero de Linhas		: O número total de linhas na tabela.
 * - Tamanho em MiB			: O tamanho total da tabela em mebibytes.
 * - Utilizados em MiB		: O espaço utilizado pela tabela em mebibytes.
 * - Não Utilizado em MiB	: O espaço não utilizado pela tabela em mebibytes.
 * =====================================================================================
 *
 * Explicação das fórmulas para os cálculos:
 * ROUND((t.NPAGES * ts.PAGESIZE) / 1024 / 1024, 2):
 *   - t.NPAGES: Número de páginas alocadas para a tabela.
 *   - ts.PAGESIZE: Tamanho da página em bytes (e.g., 4096 para 4 KB, 8192 para 8 KB).
 *   - (t.NPAGES * ts.PAGESIZE) / 1024 / 1024: Converte o tamanho total de bytes para MiB.
 *   - ROUND(..., 2): Arredonda o resultado para duas casas decimais.
 * ROUND((t.CARD * t.AVGROWSIZE) / 1024 / 1024, 2):
 *   - t.CARD: Número de linhas na tabela.
 *   - t.AVGROWSIZE: Tamanho médio de uma linha em bytes.
 *   - (t.CARD * t.AVGROWSIZE) / 1024 / 1024: Converte o espaço utilizado de bytes para MiB.
 * ROUND(((t.NPAGES * ts.PAGESIZE) / 1024 / 1024) - ((t.CARD * t.AVGROWSIZE) / 1024 / 1024), 2):
 *   - Calcula o espaço não utilizado subtraindo o espaço utilizado do tamanho total.
 */

SELECT
    t.TABSCHEMA AS "Nome do Schema", -- Nome do esquema da tabela
    t.TABNAME 	AS "Nome da Tabela", -- Nome da tabela
    t.CARD 		AS "Numero de Linhas", -- Número total de linhas na tabela
    ROUND((t.NPAGES * ts.PAGESIZE) / 1024.0 / 1024.0, 2) AS "Tamanho em MiB", -- Tamanho total da tabela em MiB
    ROUND((t.CARD * t.AVGROWSIZE) / 1024.0 / 1024.0, 2)  AS "Utilizados em MiB", -- Espaço utilizado em MiB
    ROUND(((t.NPAGES * ts.PAGESIZE) / 1024.0 / 1024.0) - ((t.CARD * t.AVGROWSIZE) / 1024.0 / 1024.0), 2) AS "Não Utilizado em MiB" -- Espaço não utilizado em MiB
FROM
    SYSCAT.TABLES t -- Visão do catálogo que contém metadados das tabelas
    INNER JOIN SYSCAT.TABLESPACES ts ON t.TBSPACE = ts.TBSPACE -- Junta com a visão de tablespaces para obter o tamanho da página
WHERE
    t.TABSCHEMA NOT IN ('SYSIBM', 'SYSCAT', 'SYSSTAT', 'SYSIBMADM', 'SYSTOOLS') -- Exclui esquemas do sistema
    AND t.TYPE = 'T' -- Inclui apenas tabelas normais (exclui visões, tabelas temporárias, etc.)
    AND t.NPAGES > 0 -- Exclui tabelas sem páginas alocadas
ORDER BY
    "Tamanho em MiB" DESC; -- Ordena pelo tamanho total em MiB