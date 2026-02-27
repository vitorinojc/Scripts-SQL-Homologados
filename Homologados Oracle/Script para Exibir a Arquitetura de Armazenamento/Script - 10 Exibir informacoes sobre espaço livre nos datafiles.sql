/* 
 * =====================================================================================
 * Query 10: Obter Informações sobre Espaço Livre nos Arquivos de Dados
 * 
 * O que é Espaço Livre?
 * -------------------------------------------------------------------------------------
 * O espaço livre refere-se ao espaço não utilizado dentro dos dataafiles no
 * banco de dados. Compreender o espaço livre disponível é crucial para o gerenciamento
 * eficaz do armazenamento e para evitar problemas de falta de espaço.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query fornece informações sobre o espaço livre disponível nos dataafiles
 * para cada tablespace. Ela retorna a contagem de fragmentos de espaço livre, bem como
 * estatísticas de blocos livres (máximo, mínimo, médio e total).
 * 
 * Resultado:
 * - TABLESPACE	: O nome do tablespace.
 * - FILE_ID	: O identificador do arquivo de dados.
 * - PIECES		: O número de fragmentos de espaço livre.
 * - MAXIMUM	: O número máximo de blocos livres em um fragmento.
 * - MINIMUM	: O número mínimo de blocos livres em um fragmento.
 * - AVERAGE	: O número médio de blocos livres em um fragmento.
 * - TOTAL		: O total de blocos livres em todos os fragmentos.
 * Notas		: Datafiles são arquivos físicos no sistema de arquivos que armazenam 
				  os dados reais de um banco de dados Oracle. Eles são componentes 
				  fundamentais da arquitetura de armazenamento do Oracle e são 
				  associados a um tablespace. Cada tablespace pode consistir em um ou 
				  mais datafiles, e todos os objetos de banco de dados, como tabelas 
				  e índices, são armazenados dentro desses arquivos.
				  
 * =====================================================================================
 */

SELECT 
    TABLESPACE_NAME "Nome da tablespace", -- Nome do tablespace
    FILE_ID,                      -- Identificador do arquivo de dados
    COUNT(*) AS "Nr. de fragmentos",     -- Número de fragmentos de espaço livre
    MAX(blocks) "Nr. max blocos livres", -- Número máximo de blocos livres em um fragmento
    MIN(blocks) "Nr. min blocos livres", -- Número mínimo de blocos livres em um fragmento
    AVG(blocks) "Nr. méd blocos livres", -- Número médio  de blocos livres em um fragmento
    SUM(blocks) "Total blocos livres"    -- Total de blocos livres em todos os fragmentos
FROM 
    DBA_FREE_SPACE                -- View que contém informações sobre o espaço livre no banco de dados
GROUP BY 
    TABLESPACE_NAME, FILE_ID;     -- Agrupando pelos nomes de tablespace e identificador de arquivo
