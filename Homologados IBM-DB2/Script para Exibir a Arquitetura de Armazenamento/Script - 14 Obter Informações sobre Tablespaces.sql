/*
 * =====================================================================================
 * Nome do Script            : db2_Extent_Report.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-17
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas
 * Operacionais            : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador             : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 * Núcleos                 : 2 CPUs virtuais.
 * - Memória RAM Mínima      : 4 GB.
 * - Espaço em Disco         : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios             : Conexão com o banco de dados e SELECT nas visões SYSCAT.TABLESPACES e SYSIBMADM.TBSP_UTILIZATION.
 *
 *
 * O que são Tablespaces?
 * -------------------------------------------------------------------------------------
 * Um tablespace no IBM DB2 é uma unidade lógica de armazenamento que gerencia o espaço
 * físico onde os dados do banco de dados são armazenados. Ele é composto por um ou mais
 * containers (diretórios, arquivos ou dispositivos brutos) e organiza a alocação de
 * espaço em extensões, que são um grupo de páginas.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações sobre a configuração e utilização dos tablespaces
 * no IBM DB2, com foco no tamanho das extensões e no gerenciamento automático do
 * espaço. Ela fornece detalhes sobre o nome do tablespace, o tamanho da página,
 * o tamanho da extensão (em páginas), e se o tablespace possui auto-dimensionamento
 * habilitado.
 *
 * Resultado:
 * - TABLESPACE              : O nome do tablespace.
 * - PAGE_SIZE_BYTES         : O tamanho da página do tablespace (em bytes).
 * - EXTENT_SIZE_PAGES       : O tamanho da extensão do tablespace (em número de páginas).
 * - IS_AUTO_RESIZE_ENABLED  : Indica se o tablespace tem auto-dimensionamento habilitado (0 = Não, 1 = Sim).
 * =====================================================================================
 */

SELECT
    T.TBSPACE 		AS "Nome do TableSpace",            -- Nome do tablespace da visão de catálogo SYSCAT.TABLESPACES
    T.PAGESIZE 		AS "Tamanho da Página (Bytes)",     -- Tamanho da página do tablespace em bytes (de SYSCAT.TABLESPACES)
    T.EXTENTSIZE 	AS "Tamanho do Extent",   			-- Tamanho da extensão do tablespace em número de páginas (de SYSCAT.TABLESPACES)
    CASE						
        WHEN U.TBSP_AUTO_RESIZE_ENABLED = 1 THEN 
		     "Sim" -- Verifica se o auto-dimensionamento está habilitado (de SYSIBMADM.TBSP_UTILIZATION)
        ELSE 
		     "Não"
    END AS "Auto Redinificão de Tamanho"
FROM
    SYSCAT.TABLESPACES T                   -- Visão de catálogo para informações básicas dos tablespaces
JOIN
    SYSIBMADM.TBSP_UTILIZATION U ON T.TBSPACEID = U.TBSP_ID; -- Visão administrativa para detalhes de utilização, incluindo auto-resize