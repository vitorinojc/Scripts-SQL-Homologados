/*
 * =====================================================================================
 * Nome do Script         : db2_TablespaceSpace_report.sql
 * Autor do Script        : [Seu Nome/Nome da Instituição]
 * Data de Criação        : 2025-07-03
 * Data da Última Alteração: 2025-07-17 -- Data atualizada para refletir a correção final
 * SGBD                   : IBM DB2
 * Versão do SGBD         : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas
 *   Operacionais         : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador          : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 *   Núcleos              : 2 CPUs virtuais.
 * - Memória RAM Mínima   : 4 GB.
 * - Espaço em Disco      : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios          : Conexão com o banco de dados e SELECT na visão
 * SYSIBMADM.TBSP_UTILIZATION.
 *
 * O que é Espaço Livre?
 * -------------------------------------------------------------------------------------
 * O espaço livre refere-se ao espaço não utilizado dentro dos containers e páginas dos
 * tablespaces. Compreender o espaço livre disponível é crucial para o gerenciamento
 * eficaz do armazenamento e para evitar problemas de falta de espaço.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query fornece informações sobre o espaço livre disponível em cada tablespace,
 * considerando a estrutura de containers e páginas do DB2. Ela retorna o total de
 * páginas livres, bem como estatísticas de uso para cada tablespace.
 *
 * Resultado:
 * - TBSP_NAME: O nome do tablespace.
 * - TBSP_TOTAL_SIZE_MB: O tamanho total do tablespace em MB.
 * - TBSP_USED_SIZE_MB: O espaço utilizado do tablespace em MB.
 * - TBSP_FREE_SIZE_MB: O espaço livre disponível no tablespace em MB.
 * - TBSP_PCT_USED: A porcentagem de espaço utilizado no tablespace.
 * - TBSP_PCT_FREE: A porcentagem de espaço livre no tablespace.
 * =====================================================================================
 */

SELECT
    T.TBSP_NAME
	AS "Nome do Tablespace,               -- Nome do tablespace
    DECIMAL(T.TBSP_TOTAL_PAGES * T.TBSP_PAGE_SIZE / (1024 * 1024), 10, 2) 
	AS "TOTAL_SIZE_MB", -- Tamanho total do tablespace em MB
    DECIMAL(T.TBSP_USED_PAGES * T.TBSP_PAGE_SIZE / (1024 * 1024), 10, 2) 
	AS "USED_SIZE_MB",   -- Espaço utilizado do tablespace em MB
    DECIMAL(T.TBSP_FREE_PAGES * T.TBSP_PAGE_SIZE / (1024 * 1024), 10, 2) 
	AS "FREE_SIZE_MB",   -- Espaço livre do tablespace em MB
    DECIMAL(CASE
        WHEN T.TBSP_TOTAL_PAGES = 0 THEN 0
        ELSE (T.TBSP_USED_PAGES * 100.0) / T.TBSP_TOTAL_PAGES
    END, 5, 2) AS "PCT_USED",             -- Porcentagem de espaço utilizado
    DECIMAL(CASE
        WHEN T.TBSP_TOTAL_PAGES = 0 THEN 0
        ELSE (T.TBSP_FREE_PAGES * 100.0) / T.TBSP_TOTAL_PAGES
    END, 5, 2) AS "PCT_FREE"              -- Porcentagem de espaço livre
FROM
    SYSIBMADM.TBSP_UTILIZATION AS T      -- Visão administrativa que fornece informações
                                         -- sobre a utilização do espaço em tablespaces
WITH UR;                                 -- Nível de isolamento Uncommitted Read para evitar bloqueios
                                         -- e garantir leitura sem espera, ideal para tabelas de catálogo.