/*
 * =====================================================================================
 * Nome do Script            : db2_Container_Utilization_Report.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-17
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas
 *   Operacionais            : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador             : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 *   Núcleos                 : 2 CPUs virtuais.
 * - Memória RAM Mínima      : 4 GB.
 * - Espaço em Disco         : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios             : Conexão com o banco de dados e SELECT na visão SYSIBMADM.CONTAINER_UTILIZATION.
 *
 * O que são Containers?
 * -------------------------------------------------------------------------------------
 * Em IBM DB2, os containers são os objetos físicos que compõem um tablespace.
 * Um container pode ser um diretório, um arquivo simples ou um dispositivo bruto,
 * onde os dados do tablespace são realmente armazenados. Eles são o equivalente
 * conceitual dos datafiles do Oracle, sendo as unidades físicas que contêm as páginas
 * (blocks no Oracle) de dados.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações detalhadas sobre a utilização dos containers
 * dos tablespaces no banco de dados DB2. Inclui o nome do tablespace, o caminho
 * físico do container, o tamanho total e o espaço utilizado no sistema de arquivos
 * onde o container reside. Isso é o mais próximo do que o DBA_DATA_FILES do Oracle
 * oferece em termos de nome do arquivo e sua capacidade/uso de blocos.
 *
 * Resultado:
 * - TBSP_NAME             : O nome do tablespace ao qual o container pertence.
 * - CONTAINER_NAME        : O caminho completo ou nome do arquivo/diretório físico do container.
 * - FS_TOTAL_SIZE_KB      : O tamanho total do sistema de arquivos do container em KB.
 * - FS_USED_SIZE_KB       : O espaço utilizado no sistema de arquivos do container em KB.
 * - FS_FREE_SIZE_KB       : O espaço livre disponível no sistema de arquivos do container em KB.
 * =====================================================================================
 */
SELECT
    TBSP_NAME 						AS "Nome do TableSpace",       -- Nome do tablespace
    VARCHAR(CONTAINER_NAME, 255) 	AS "Localização do Container", -- Caminho completo do container, com cast para garantir tamanho
    FS_TOTAL_SIZE_KB 				AS "Tamanho do Container",     -- Tamanho total do sistema de arquivos do container em KB (corrigido)
    FS_USED_SIZE_KB 				AS "Espaço Utilizado pelo Container", -- Espaço utilizado no sistema de arquivos do container em KB (corrigido)
   (FS_TOTAL_SIZE_KB - 
	FS_USED_SIZE_KB) 				AS "Espaço Livre no Container" 		  -- Espaço livre no sistema de arquivos do container em KB
FROM
    SYSIBMADM.CONTAINER_UTILIZATION;