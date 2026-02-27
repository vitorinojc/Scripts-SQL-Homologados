/* 
 * =====================================================================================
 * Query 6: Verificar o Tamanho dos Blocos de Dados
 * 
 * O que é um Bloco de Dados (Data Block)?
 * -------------------------------------------------------------------------------------
 * Um bloco de dados é a menor unidade de armazenamento no Oracle Database. Quando os
 * dados são gravados no banco, eles são armazenados em blocos de dados. O tamanho do 
 * bloco de dados é configurável e pode afetar o desempenho do banco.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe o tamanho configurado dos blocos de dados no banco de dados, que
 * é a menor unidade de armazenamento.
 * 
 * Resultado:
 * - Tamanho do Bloco (Bytes): O tamanho de cada bloco de dados em bytes.
 * =====================================================================================
 * Notas				: Estas informações são extraidas de Views que fazem parte do
                          dicionário de dados do Oracle Database.
 
*/
SELECT 
    value AS "Tamanho do Bloco (Bytes)" -- Tamanho de cada bloco de dados em bytes
FROM 
    v$parameter -- View
WHERE 
    name = 'db_block_size'; -- Parâmetro que armazena o tamanho do bloco de dados