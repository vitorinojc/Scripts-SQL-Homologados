/*
 * =====================================================================================
 * Nome do Script : db2_tablespace_container_free_space_report.sql
 * Autor do Script: [Seu Nome/Nome da Instituição]
 * Data de Criação: 2025-07-03
 * Data da Última Alteração: 2025-07-04
 * SGBD: IBM DB2
 * Versão do SGBD: DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas Operacionais: Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador: x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de Núcleos: 2 CPUs virtuais.
 * - Memória RAM Mínima: 4 GB.
 * - Espaço em Disco: 2 GB para instalação e espaço adicional para dados.
 * - Privilégios: Conexão com o banco de dados e SELECT nas visões SYSIBMADM.TBSP_UTILIZATION e SYSIBMADM.CONTAINER_UTILIZATION.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações detalhadas sobre o espaço alocado para cada
 * objeto (tabela ou índice) em um tablespace, e também lista os containers
 * associados a esse tablespace. Ela fornece o tamanho em páginas e em megabytes
 * que cada objeto ocupa, juntamente com as propriedades de tamanho de página e
 * extensão do tablespace onde o objeto reside. Além disso, para cada objeto,
 * a query listará os IDs e nomes de todos os containers associados ao tablespace
 * em que o objeto reside, fornecendo uma visão completa da estrutura de armazenamento do tablespace.
 *
 * Esta é a abordagem mais próxima para verificar a "alocação de extensões" no
 * nível do segmento (objeto) no IBM DB2 Community Edition, visto que as views
 * de catálogo não expõem detalhes de cada extensão individual por objeto.
 *
 * Resultado:
 * - Nome do Objeto: O nome da tabela ou índice.
 * - Schema do Objeto: O schema ao qual o objeto pertence.
 * - Tablespace: O nome do tablespace onde o objeto está localizado.
 * - ID do Container: O identificador único de um container que pertence ao tablespace.
 * - Nome do Container: O caminho completo do arquivo ou diretório físico do container.
 * - Tamanho da Página (Bytes): O tamanho de cada página no tablespace do objeto.
 * - Tamanho da Extensão (Páginas): O número de páginas que compõem uma extensão
 *   para o tablespace do objeto.
 * - Páginas de Dados: Número de páginas usadas pelos dados da tabela.
 * - Páginas de Índice: Número de páginas usadas pelos índices da tabela.
 * - Total de Páginas Alocadas: Soma das páginas de dados e índice para o objeto.
 * - Tamanho Total Alocado (MB): O tamanho total em megabytes consumido pelo objeto.
 *
 * Observação Importante:
 * Colunas como "ID da Extensão" (extent_id) e "ID do Bloco Inicial" (block_id)
 * para *extensões individuais de objetos específicos* (tabelas/índices) não são
 * expostas diretamente em views de catálogo da IBM DB2 Community Edition. O DB2
 * gerencia a alocação de extensões e páginas em um nível mais interno para o usuário
 * final através das views de catálogo. Ao incluir o ID e Nome do Container, a query
 * lista os containers *do tablespace* onde o objeto reside, e não os containers
 * específicos que contêm as extensões individuais daquele objeto.
 * =====================================================================================
 */
SELECT
    t.TABNAME 					AS "Nome do Objeto",             -- Nome da tabela ou índice (equivalente a segment_name do Oracle)
    t.TABSCHEMA 				AS "Schema do Objeto",          -- Schema ao qual o objeto pertence
    ts.TBSPACE 					AS "Tablespace",                 -- Nome do tablespace (equivalente a tablespace_name do Oracle)
    cu.CONTAINER_ID 			AS "ID do Container",       -- ID do container que pertence ao tablespace do objeto
    cu.CONTAINER_NAME 			AS "Nome do Container",   -- Caminho físico do container que pertence ao tablespace do objeto
    ts.PAGESIZE 				AS "Tamanho da Página (Bytes)", -- Tamanho de cada página no tablespace
    ts.EXTENTSIZE 				AS "Tamanho da Extensão (Páginas)", -- Número de páginas em uma extensão para este tablespace
    ati.DATA_OBJECT_P_SIZE 		AS "Páginas de Dados", -- Número de páginas usadas pelos dados da tabela (obtido de ADMINTABINFO)
    ati.INDEX_OBJECT_P_SIZE 	AS "Páginas de Índice", -- Número de páginas usadas pelos índices da tabela (obtido de ADMINTABINFO)
    (ati.DATA_OBJECT_P_SIZE + 
	 ati.INDEX_OBJECT_P_SIZE) 	AS "Total de Páginas Alocadas", -- Total de páginas para o objeto
    -- Calcula o tamanho total alocado em MB para o objeto, usando o total de páginas e o tamanho da página do tablespace.
    DECIMAL(FLOAT(ati.DATA_OBJECT_P_SIZE + 
	              ati.INDEX_OBJECT_P_SIZE) * 
				  ts.PAGESIZE / 1024 / 1024, 10, 2) 
								AS "Tamanho Total Alocado (MB)"
FROM
    SYSCAT.TABLES AS t                          -- View de catálogo para informações de tabelas
INNER JOIN
    SYSCAT.TABLESPACES AS ts                    -- View de catálogo para informações de tablespaces
    ON t.TBSPACEID = ts.TBSPACEID               -- Junta por ID do tablespace para correlacionar tabelas com seus tablespaces
INNER JOIN
    SYSIBMADM.ADMINTABINFO AS ati               -- View de administração para informações detalhadas de tabelas (inclui tamanhos)
    ON t.TABSCHEMA = ati.TABSCHEMA              -- Junta por schema da tabela
    AND t.TABNAME = ati.TABNAME                 -- Junta por nome da tabela
LEFT JOIN
    SYSIBMADM.CONTAINER_UTILIZATION AS cu       -- View de administração para utilização de containers
    ON ts.TBSPACEID = cu.TBSP_ID                -- Junta por ID do tablespace para listar os containers do tablespace
WHERE
    t.TYPE IN ('T', 'I')                        -- Filtra por tabelas ('T') e índices ('I') para focar em objetos de armazenamento
    AND t.TBSPACEID IS NOT NULL                 -- Garante que o objeto está associado a um tablespace
ORDER BY
    ts.TBSPACE, t.TABNAME, cu.CONTAINER_ID     -- Ordena os resultados por tablespace, nome do objeto e ID do container
WITH UR; -- Nível de isolamento Uncommitted Read para evitar bloqueios-- Nível de isolamento Uncommitted Read para evitar bloqueios
/*
WITH UR Significa: WITH Uncommitted Read
É um nível de isolamento que permite ler dados sem bloquear e sem esperar por locks.
Vantagens:
			Mais rápido para consultas de metadados.
			Evita contenção e esperas em ambientes concorrentes.
			Totalmente seguro para consultas no catálogo, pois essas tabelas são 
			somente leitura e autogerenciadas pelo DB2.
Verificar o tamanho do cluster no sistema de arquivo do Windows
	fsutil fsinfo ntfsinfo C:
*/