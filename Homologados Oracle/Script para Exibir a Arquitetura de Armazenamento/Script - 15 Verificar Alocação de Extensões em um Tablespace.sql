/* 
 * =====================================================================================
 * Query 2: Verificar Alocação de Extensões em um Tablespace
 * 
 * O que é uma Extensão (Extent)?
 * -------------------------------------------------------------------------------------
 * Uma extensão é uma coleção de blocos de dados contíguos que são alocados a um
 * segmento (como uma tabela ou um índice) quando mais espaço é necessário. Cada
 * extensão pode estar alocada em um ou mais datafiles.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações detalhadas sobre as extensões alocadas para cada
 * segmento em um tablespace, incluindo o identificador do arquivo, o bloco inicial
 * e o tamanho da extensão.
 * 
 * Resultado:
 * - Nome do Segmento			: O nome da tabela ou índice associado ao segmento.
 * - Tablespace					: O nome do tablespace onde o segmento está localizado.
 * - ID da Extensão				: Identificador único da extensão.
 * - ID do Arquivo				: O identificador do datafile onde a extensão está localizada.
 * - ID do Bloco Inicial		: O bloco inicial onde começa a extensão.
 * - Número de Blocos			: A quantidade de blocos alocados para a extensão.
 * - Tamanho da Extensão (MB)	: O tamanho da extensão em megabytes.
 * =====================================================================================
 */

SELECT
    segment_name 		AS "Nome do Segmento",        -- Nome da tabela, índice ou outro objeto
    tablespace_name 	AS "Tablespace",              -- Nome do tablespace que contém o segmento
    extent_id 			AS "ID da Extensão",          -- Identificador único da extensão
    file_id 			AS "ID do Arquivo",           -- ID do arquivo físico onde a extensão está
    block_id 			AS "ID do Bloco Inicial",     -- Bloco inicial da extensão
    blocks 				AS "Número de Blocos",        -- Quantidade de blocos alocados para a extensão
    bytes / 1024 / 1024 AS "Tamanho da Extensão (MiB)" -- Tamanho da extensão em MiB
FROM
    dba_extents                                        -- View que contém informações sobre as extensões
ORDER BY
    tablespace_name, segment_name, extent_id; 		   -- Ordena por tablespace, nome do segmento e extensão
