/* 
 * =====================================================================================
 * Query 5: Verificar Detalhes das Extensões de um Segmento
 * 
 * O que é uma Extensão?
 * -------------------------------------------------------------------------------------
 * Uma extensão (extent) é uma coleção de blocos de dados contíguos em um datafile.
 * Quando o espaço alocado para um segmento não é suficiente, novas extensões são
 * alocadas. Cada extensão pode estar em um datafile diferente, mas faz parte de um 
 * único segmento.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações detalhadas sobre as extensões (extents) alocadas para um
 * segmento específico de uma tabela ou índice.
 * 
 * Parâmetros:
 * - NOME_DO_SEGMENTO: Substituir pelo nome do segmento (tabela ou índice) que deseja analisar.
 * 
 * Resultado:
 * - Nome do Segmento	: Nome da tabela ou índice que está utilizando o segmento.
 * - ID da Extensão		: Identificador único da extensão.
 * - ID do Arquivo		: O datafile onde a extensão está armazenada.
 * - Tamanho (MB)		: O tamanho da extensão em megabytes.
 * Notas				: Estas informações são extraidas de Views que fazem parte do
                          dicionário de dados do Oracle Database.
 * =====================================================================================
 */
SELECT 
    e.segment_name 			AS "Nome do Segmento",      -- Nome do segmento ao qual as extensões pertencem
    e.tablespace_name 		AS "Nome do Tablespace", -- Nome do tablespace onde o segmento está localizado
    e.extent_id 			AS "ID da Extensão",           -- Identificador único da extensão
    e.bytes / 1024 / 1024 	AS "Tamanho (MB)",   -- Tamanho da extensão em MB
    e.file_id 				AS "ID do Arquivo"               -- ID do datafile onde a extensão está armazenada
FROM 
    dba_extents e  -- View que verifica extensões a nível de banco de dados
WHERE 
    e.segment_name = 'NOME_DO_SEGMENTO' -- Substitua pelo nome do segmento
ORDER BY 
    e.extent_id;