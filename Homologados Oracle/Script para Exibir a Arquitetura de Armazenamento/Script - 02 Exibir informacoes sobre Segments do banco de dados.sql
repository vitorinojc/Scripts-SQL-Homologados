/* 
 * =====================================================================================
 * Query 4: Verificar Detalhes dos Segmentos
 * 
 * O que é um Segmento?
 * -------------------------------------------------------------------------------------
 * Um segmento é uma unidade lógica de armazenamento dentro de um tablespace, usado por
 * objetos como tabelas, índices, entre outros. Cada tabela ou índice é associado a um 
 * segmento, que é composto por extensões.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações sobre os segmentos alocados no banco de dados, que
 * correspondem a objetos como tabelas e índices.
 * 
 * Resultado:
 * - Nome do Segmento		: Nome do objeto (tabela, índice, etc.) utilizando o segmento.
 * - Tipo de Segmento		: O tipo do segmento (TABLE, INDEX, etc.).
 * - Nome do Tablespace		: O tablespace onde o segmento está armazenado.
 * - Tamanho (MB)			: O tamanho do segmento em megabytes.
 * - Quantidade de Extensões: Número de extensões alocadas para o segmento.
 * Notas					: Estas informações são extraidas de Views que fazem parte do
                              dicionário de dados do Oracle Database.
 * =====================================================================================
 */

SELECT 
    s.segment_name 		    AS "Nome do Segmento",   -- Nome do segmento (como uma tabela 
													 -- ou índice)
    s.segment_type 			AS "Tipo de Segmento",   -- Tipo de segmento (tabela, índice, 
													 -- etc.)
    s.tablespace_name 		AS "Nome do Tablespace", -- Nome do tablespace onde o segmento 
													 -- está armazenado
    s.bytes / 1024 / 1024 	AS "Tamanho (MB)",   	 -- Tamanho ocupado pelo segmento em MB
    s.extents 				AS "Quantidade de Extensões"     -- Número de extensões alocadas para o segmento
FROM 
    dba_segments s -- View que contém informações sobre todos os segmentos
ORDER BY 
    s.tablespace_name, s.segment_name;