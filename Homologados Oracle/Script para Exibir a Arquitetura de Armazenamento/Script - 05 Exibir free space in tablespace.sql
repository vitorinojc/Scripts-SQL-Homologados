/* 
 * =====================================================================================
 * Query 5: Verificar Espaço Livre em um Tablespace
 * 
 * O que é Espaço Livre em um Tablespace?
 * -------------------------------------------------------------------------------------
 * O espaço livre em um tablespace refere-se aos blocos de dados que ainda não foram
 * alocados para qualquer segmento (tabelas, índices, etc.). Esses blocos são
 * gerenciados pelo Oracle e são indicados como disponíveis para alocação futura.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações sobre o espaço livre em cada tablespace, mostrando
 * o número de blocos de dados livres, seus tamanhos e a localização dos blocos livres
 * nos datafiles. Isso pode ser útil para verificar a capacidade disponível de um
 * tablespace e entender onde novas extensões podem ser alocadas.
 * 
 * Resultado:
 * - Tablespace: O nome do tablespace.
 * - ID do Arquivo		: O identificador do datafile onde o espaço livre está localizado.
 * - ID do Bloco Inicial: O bloco inicial onde começa a região livre.
 * - Número de Blocos	: A quantidade de blocos livres contíguos.
 * - Tamanho Livre (MB)	: O tamanho livre em megabytes.
 * Notas				: As views utilizadas estão presentes no dicionário de dados
 
 * =====================================================================================
 */
SELECT
    tablespace_name 	AS "Tablespace",          -- Nome do tablespace
    file_id 			AS "ID do Arquivo",       -- ID do arquivo físico (datafile)
    block_id 			AS "ID do Bloco Inicial", -- Bloco inicial do espaço livre
    blocks 				AS "Número de Blocos",    -- Quantidade de blocos livres
    bytes / 1024 / 1024 AS "Tamanho Livre (MB)"   -- Tamanho do espaço livre em MB
FROM
    dba_free_space                       -- View que armazena informações sobre espaço livre
ORDER BY
    tablespace_name, block_id;           -- Ordena por tablespace e bloco inicial
