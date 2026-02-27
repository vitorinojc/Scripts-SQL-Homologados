/* 
 * =====================================================================================
 * Query: Obter Informações sobre Espaço Livre nos Arquivos de Dados
 * 
 * O que é Espaço Livre?
 * -------------------------------------------------------------------------------------
 * O espaço livre refere-se ao espaço não utilizado dentro dos arquivos de dados no
 * banco de dados. Compreender o espaço livre disponível é crucial para o gerenciamento
 * eficaz do armazenamento e para evitar problemas de falta de espaço.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query fornece informações sobre o espaço livre disponível nos arquivos de dados
 * para cada tablespace. Ela retorna a contagem de fragmentos de espaço livre, bem como
 * estatísticas de blocos livres (máximo, mínimo, médio e total).
 * 
 * Resultado:
 * - TABLESPACE: O nome do tablespace.
 * - FILE_ID: O identificador do arquivo de dados.
 * - PIECES: O número de fragmentos de espaço livre.
 * - MAXIMUM: O número máximo de blocos livres em um fragmento.
 * - MINIMUM: O número mínimo de blocos livres em um fragmento.
 * - AVERAGE: O número médio de blocos livres em um fragmento.
 * - TOTAL: O total de blocos livres em todos os fragmentos.
 * =====================================================================================
 */

SELECT 
    TABLESPACE_NAME AS "TABLESPACE",   -- Nome do tablespace
    FILE_ID AS 		AS "FILE ID",      -- Identificador do arquivo de dados
    COUNT(*) 		AS "FRAGMENTOS,    -- Número de fragmentos de espaço livre
    MAX(blocks) 	AS "MAXIMO",      -- Número máximo de blocos livres em um fragmento
    MIN(blocks) 	AS "MINIMO",      -- Número mínimo de blocos livres em um fragmento
    AVG(blocks) 	AS "MÉDIA    -- Número médio de blocos livres em um fragmento
    SUM(blocks) 	AS "TOTAL"         -- Total de blocos livres em todos os fragmentos
FROM 
    DBA_FREE_SPACE                     -- ViEW que contém informações sobre o espaço 
									   -- livre no banco de dados
GROUP BY 
    TABLESPACE_NAME, FILE_ID;          -- Agrupando pelos nomes de tablespace e 
									   -- identificador de arquivo