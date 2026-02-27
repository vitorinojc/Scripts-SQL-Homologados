/* 
 * =====================================================================================
 * Query: Obter Informações sobre Tabelas e seu Tamanho em um Banco de Dados Oracle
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
 * Explicação da fórmulas para os cálculos
 * ROUND((blocks * 8) / 1024, 2): blocks representa o número de blocos que a tabela ocupa
                                  blocks * 8, corresponde à multiplicação do número de
								  blocos pelo tamanho de cada bloco, que neste caso é
								  8 KiB
								  /1024, equivale à divisão do total de Kibebytes por 1024
								  para converter Kibibytes em Mebibytes
								  ROUND(..., 2) é usada para arredondar o resultado final
								  para duas casas decimais
 
 */                               

SELECT 
    owner 		AS "Schema",  			-- Nome do esquema
    table_name 	AS "Nome da Tabela",  	-- Nome da tabela
    num_rows 	AS "Numero de Linhas",  -- Número de linhas na tabela
    ROUND((blocks * 8) / 1024, 2) AS "Tamanho em MiB",  -- Tamanho total da tabela em MiB
    ROUND((num_rows * avg_row_len) / 1024 / 1024, 2) AS "Utilizados em MiB",  -- Espaço utilizado em MiB
    ROUND(((blocks * 8) / 1024) - ((num_rows * avg_row_len) / 1024 / 1024), 2) AS "Não Utilizado em MiB"  -- Espaço não utilizado em MiB
FROM 
    ALL_TAB_STATISTICS  				-- View que contém estatísticas de tabelas
WHERE 
    owner NOT IN ('SYS', 'SYSTEM')   	-- Exclui esquemas do sistema
    AND table_name NOT LIKE 'BIN$%'  	-- Exclui tabelas marcadas para exclusão
ORDER BY 
    "Tamanho em MiB" DESC;  			-- Ordena pelo tamanho total em MiB
