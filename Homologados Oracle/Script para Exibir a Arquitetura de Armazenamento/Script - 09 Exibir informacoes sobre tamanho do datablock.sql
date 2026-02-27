/* 
 * =====================================================================================
 * Query 09: Obter o Tamanho do Data Block
 * 
 * O que é DB_BLOCK_SIZE?
 * -------------------------------------------------------------------------------------
 * O parâmetro DB_BLOCK_SIZE especifica o tamanho do bloco de dados em bytes. Este
 * tamanho é fundamental, pois define a unidade mínima de armazenamento para dados no
 * Oracle Database e afeta a performance e a eficiência do uso de espaço no banco de dados.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna o valor do parâmetro DB_BLOCK_SIZE, que indica o tamanho do bloco
 * de dados do banco de dados em bytes.
 * 
 * Resultado:
 * - NAME: O nome do parâmetro (neste caso, DB_BLOCK_SIZE).
 * - VALUE: O valor do parâmetro, que é o tamanho do bloco em bytes.
 * =====================================================================================
 */
SELECT 
    NAME 	AS "Nome do Parâmetro", -- Nome do parâmetro
    VALUE 	AS "Valor"              -- Valor do parâmetro
FROM 
    V$PARAMETER                     -- View que contém informações sobre parâmetros de inicialização
WHERE 
    NAME = 'db_block_size';         -- Filtra para obter apenas o parâmetro DB_BLOCK_SIZE
