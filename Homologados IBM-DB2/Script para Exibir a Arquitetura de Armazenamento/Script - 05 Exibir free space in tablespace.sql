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
 * Objetivo:
 * -------------------------------------------------------------------------------------
 * Verificar o espaço livre e utilizado em tablespaces e seus respectivos containers
 * no IBM DB2. Esta query é crucial para o monitoramento da capacidade de armazenamento,
 * planejamento de expansão e identificação de potenciais gargalos de espaço em disco.
 *
 * O que é um Tablespace, Container, Extent e Página no DB2?
 * -------------------------------------------------------------------------------------
 * - Tablespace : Camada lógica de armazenamento que agrupa um ou mais contêineres.
 * Define atributos como tamanho da página e tamanho da extensão.
 * - Container  : Um arquivo físico, diretório ou dispositivo raw que pertence a um
 * tablespace e é onde os dados são realmente armazenados. No DB2,
 * o Container é análogo a um Segment do Oracle.
 * - Extent     : Conjunto de páginas contíguas alocadas no disco. O DB2 aloca espaço
 * em extensões, não em páginas individuais.
 * - Página     : Menor unidade de E/S (entrada/saída) no DB2. Todos os dados são
 * lidos ou gravados em páginas. No DB2, a Página é análoga a um
 * Data Block do Oracle.
 *
 * Detalhes da Query:
 * -------------------------------------------------------------------------------------
 * Esta query une as visões administrativas SYSIBMADM.TBSP_UTILIZATION e
 * SYSIBMADM.CONTAINER_UTILIZATION para fornecer métricas detalhadas de
 * utilização de espaço tanto a nível de tablespace quanto de container.
 *
 * Comentários Inline (Colunas da Saída):
 * -------------------------------------------------------------------------------------
 * - Tablespace_Name           : Nome do tablespace (originado de TBSP_NAME em TBSP_UTILIZATION).
 * - Container_ID              : Identificador único do container dentro do tablespace (CONTAINER_ID em CONTAINER_UTILIZATION).
 * - Container_Path            : Caminho completo do arquivo ou diretório do container (CONTAINER_NAME em CONTAINER_UTILIZATION).
 * - Tablespace_Total_Size_MB  : Tamanho total alocado para o tablespace em Megabytes (calculado de TBSP_TOTAL_SIZE_KB em TBSP_UTILIZATION).
 * - Tablespace_Used_Size_MB   : Tamanho utilizado no tablespace em Megabytes (calculado de TBSP_USED_SIZE_KB em TBSP_UTILIZATION).
 * - Tablespace_Free_Size_MB   : Tamanho livre disponível no tablespace em Megabytes (calculado de TBSP_FREE_SIZE_KB em TBSP_UTILIZATION).
 * - Container_Total_Size_MB   : Tamanho total alocado para o container em Megabytes (calculado de FS_TOTAL_SIZE_KB em CONTAINER_UTILIZATION).
 * - Container_Used_Size_MB    : Tamanho utilizado no container em Megabytes (calculado de FS_USED_SIZE_KB em CONTAINER_UTILIZATION).
 * - Container_Free_Size_MB    : Tamanho livre no container em Megabytes (calculado de FS_TOTAL_SIZE_KB - FS_USED_SIZE_KB em CONTAINER_UTILIZATION).
 *
 * Importante – Nível de Isolamento:
 * -------------------------------------------------------------------------------------
 * - A query termina com `WITH UR` (Uncommitted Read) para evitar bloqueios e permitir
 * leitura não isolada de dados das visões administrativas. Ideal para relatórios
 * de monitoramento de desempenho e estado.
 *
 * Parâmetros:
 * - Nenhum.
 *
 * Resultado (saídas):
 * - Tabelaspace_Name          : Nome do tablespace.
 * - Container_ID              : ID do container.
 * - Container_Path            : Caminho físico do container.
 * - Tablespace_Total_Size_MB  : Tamanho total do tablespace em MB.
 * - Tablespace_Used_Size_MB   : Espaço usado no tablespace em MB.
 * - Tablespace_Free_Size_MB   : Espaço livre no tablespace em MB.
 * - Container_Total_Size_MB   : Tamanho total do container em MB.
 * - Container_Used_Size_MB    : Espaço usado no container em MB.
 * - Container_Free_Size_MB    : Espaço livre no container em MB.
 *
 * =====================================================================================
 */
SELECT
    TU.TBSP_NAME 	  AS "Nome do Tablespace",    -- Nome do tablespace
    CU.CONTAINER_ID   AS "ID do Container",       -- Identificador do container
    CU.CONTAINER_NAME AS "Path do Container",     -- Caminho do container (arquivo ou diretório)
    DECIMAL(TU.TBSP_TOTAL_SIZE_KB / 1024.0, 10, 2) AS "Tamanho Total do Tablespace (MB)", -- Tamanho total do tablespace em MB
    DECIMAL(TU.TBSP_USED_SIZE_KB / 1024.0, 10, 2)  AS "Espaço Utilizado pelo Tablespace (MB)", -- Tamanho utilizado do tablespace em MB
    DECIMAL(TU.TBSP_FREE_SIZE_KB / 1024.0, 10, 2)  AS "Tamanho livre do tablespace (MB)",   -- Tamanho livre do tablespace em MB
    DECIMAL(CU.FS_TOTAL_SIZE_KB / 1024.0, 10, 2)   AS "Tamanho do Container (MB)", -- Tamanho total do container em MB
    DECIMAL(CU.FS_USED_SIZE_KB / 1024.0, 10, 2)    AS "Espaco utilizado no Container",   -- Tamanho utilizado no container em MB
    DECIMAL((CU.FS_TOTAL_SIZE_KB - CU.FS_USED_SIZE_KB) / 1024.0, 10, 2) AS "Espaço Livre no Container",  -- Tamanho livre no container em MB
FROM
    SYSIBMADM.TBSP_UTILIZATION TU            -- Alias 'TU' para a visão de utilização do tablespace
JOIN
    SYSIBMADM.CONTAINER_UTILIZATION CU ON TU.TBSP_ID = CU.TBSP_ID -- Alias 'CU' para a visão de utilização do container
ORDER BY
    TU.TBSP_NAME, CU.CONTAINER_ID           -- Ordena por tablespace e ID do container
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