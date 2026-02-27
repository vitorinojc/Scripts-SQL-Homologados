/* 
 * =====================================================================================
 * Query: Obter Informações sobre Arquivos de Dados
 * 
 * O que são Arquivos de Dados (Datafiles)?
 * -------------------------------------------------------------------------------------
 * Os arquivos de dados são componentes físicos do banco de dados Oracle que armazenam
 * os dados reais em disco. Cada arquivo de dados é associado a um tablespace, que é uma
 * unidade lógica de armazenamento que agrupa objetos de banco de dados, como tabelas e índices.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações sobre os arquivos de dados do banco de dados, incluindo
 * o nome do arquivo, a quantidade total de blocos de dados que cada arquivo contém e o 
 * nome do tablespace ao qual o arquivo está associado. Isso é útil para monitorar o uso
 * de espaço e a estrutura de armazenamento do banco de dados.
 * 
 * Resultado:
 * - FILE_NAME		: O caminho completo do arquivo físico de dados.
 * - BLOCKS			: A quantidade total de blocos de dados no arquivo (não são endereços).
 * - TABLESPACE_NAME: O nome do tablespace ao qual o arquivo de dados pertence.
 * =====================================================================================
 */

SELECT 
    FILE_NAME,       -- Nome completo (caminho) do arquivo físico de dados
    BLOCKS,          -- Quantidade de blocos de dados no arquivo
    TABLESPACE_NAME  -- Nome do tablespace ao qual o arquivo de dados pertence
FROM 
    DBA_DATA_FILES;  -- View que contém informações sobre os arquivos de dados do 
					 -- banco de dados