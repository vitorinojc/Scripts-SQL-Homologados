/* 
 * =====================================================================================
 * Query: Obter Informações sobre Tablespaces
 * 
 * O que são Tablespaces?
 * -------------------------------------------------------------------------------------
 * Um tablespace é uma unidade de armazenamento lógica no Oracle Database que permite
 * agrupar objetos de banco de dados, como tabelas e índices, para gerenciar o espaço
 * de armazenamento. Os tablespaces ajudam a organizar e a otimizar a utilização do
 * espaço no sistema de gerenciamento de banco de dados.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações sobre a configuração de gerenciamento de espaço dos
 * tablespaces no banco de dados. Ela fornece detalhes sobre como o espaço é alocado
 * para os segmentos, incluindo o tamanho inicial das extensões, o tamanho da próxima
 * extensão, o número mínimo e máximo de extensões, e o percentual de aumento para
 * as extensões. Valores NULL em algumas colunas podem indicar configurações específicas
 * do tablespace.
 * 
 * Resultado:
 * - TABLESPACE		: O nome do tablespace.
 * - INITIAL_EXT	: O tamanho da primeira extensão alocada (em bytes).
 * - NEXT_EXT		: O tamanho da próxima extensão a ser alocada (em bytes), NULL se não aplicável.
 * - MIN_EXT		: O número mínimo de extensões que podem ser alocadas.
 * - MAX_EXT		: O número máximo de extensões que podem ser alocadas.
 * - PCT_INCREASE	: O percentual de aumento do tamanho das extensões, NULL se não aplicável.
 * =====================================================================================
 */

SELECT 
    TABLESPACE_NAME AS  "TABLESPACE",  -- Nome do tablespace
    INITIAL_EXTENT 	AS "INITIAL_EXT",  -- Tamanho da primeira extensão alocada (em bytes)
    NEXT_EXTENT 	AS "NEXT_EXT",     -- Tamanho da próxima extensão a ser alocada (em bytes)
    MIN_EXTENTS 	AS "MIN_EXT",      -- Número mínimo de extensões que podem ser alocadas
    MAX_EXTENTS 	AS "MAX_EXT",      -- Número máximo de extensões que podem ser alocadas
    PCT_INCREASE    AS  "INCREASE"     -- Percentual de aumento do tamanho das extensões
FROM 
    DBA_TABLESPACES;                   -- View que contém informações sobre todos os 
									   -- tablespaces