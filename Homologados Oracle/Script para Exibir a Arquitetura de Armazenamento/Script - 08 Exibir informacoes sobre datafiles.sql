/* 
 * =====================================================================================
 * Query 08: Obter Informações sobre Arquivos de Dados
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
	FILE_NAME:
			Descrição: O caminho completo do arquivo físico que compõe o datafile 
			(arquivo de dados).
			Medida: É uma string (texto) que representa o local e o nome do arquivo de
			dados no sistema de arquivos do servidor.
	BLOCKS:
			Descrição: Representa o número total de blocos de dados (data blocks) no 
			arquivo de dados.
			Medida: O valor na coluna BLOCKS é a quantidade de blocos de dados que o arquivo de
			dados contém, não são endereços. Cada data block é a unidade mínima de armazenamento 
			no Oracle Database. O tamanho de cada bloco de dados é definido no momento 
			da criação do banco de dados e geralmente é configurado em tamanhos como 
			8 KB, 16 KB, ou 32 KB, mas depende da configuração do banco de dados.
			Por exemplo, se o tamanho de bloco no seu banco de dados for 8 KB, e o 
			valor em BLOCKS for 1000, isso significa que o arquivo contém 
			1000 * 8 KB = 8 MB de dados.
TABLESPACE_NAME:
			Descrição: O nome do tablespace ao qual o datafile pertence.
	
 */

SELECT 
    FILE_NAME 			AS "Local dos Datafiles", -- Nome completo (caminho) do arquivo
												  --	físico de dados
    BLOCKS 				AS "Total de datablocks", -- Quantidade de blocos de dados no 
												  -- arquivo
    TABLESPACE_NAME  	AS "Nome da Tablespace"   -- Nome do tablespace ao qual o arquivo 
												  -- de dados pertence
FROM 
    DBA_DATA_FILES;          -- View que contém informações sobre os arquivos de dados do banco de dados
