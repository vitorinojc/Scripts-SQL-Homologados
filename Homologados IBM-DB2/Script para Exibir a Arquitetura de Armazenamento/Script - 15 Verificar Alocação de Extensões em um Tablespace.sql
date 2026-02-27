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
 * Operacionais            : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador             : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 * Núcleos                 : 2 CPUs virtuais.
 * - Memória RAM Mínima      : 4 GB.
 * - Espaço em Disco         : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios             : Conexão com o banco de dados e SELECT na visão SYSIBMADM.CONTAINER_UTILIZATION.
 *
 * O que é um Contêiner (Container)?
 * -------------------------------------------------------------------------------------
 * No IBM DB2, um contêiner é um espaço de armazenamento físico (um diretório, arquivo ou dispositivo bruto)
 * que pertence a um tablespace. É onde os dados são realmente armazenados em páginas.
 * Tablespaces são compostos por um ou mais contêineres.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações detalhadas sobre a utilização de espaço em cada contêiner
 * dentro dos tablespaces, fornecendo uma visão clara do espaço total, usado e livre
 * em nível de armazenamento físico.
 *
 * Resultado:
 * - Tablespace                  : O nome do tablespace ao qual o contêiner pertence.
 * - Container ID                : O identificador único para o contêiner dentro do tablespace.
 * - Caminho do Container        : O caminho físico (diretório ou arquivo) ou nome do dispositivo
 *                                 associado ao contêiner.
 * - Tipo do Container           : O tipo de armazenamento do contêiner (e.g., FILE para arquivo,
 *                                 PATH para diretório, DEVICE para dispositivo bruto).
 * - Espaço Total (MB)           : O tamanho total alocado para o contêiner em megabytes.
 * - Espaço Usado (MB)           : O espaço atualmente utilizado dentro do contêiner em megabytes.
 * - Espaço Livre (MB)           : O espaço disponível para uso no contêiner em megabytes.
 * - Percentual de Uso           : A porcentagem do espaço total do contêiner que está em uso.
 * =====================================================================================
 */

SELECT
    T.TBSPACE 			AS "Nome do Tablespace",   -- Nome do tablespace
    C.CONTAINER_ID 		AS "Container ID",         -- Identificador único do container
    C.CONTAINER_NAME 	AS "Caminho do Container", -- Caminho físico do container no 
												   -- sistema de arquivos ou nome do 
												   -- dispositivo
    C.CONTAINER_TYPE 	AS "Tipo do Container",    -- Tipo do container (FILE, PATH, 
												   -- DEVICE)
    CAST(C.TOTAL_PAGES *  T.PAGESIZE / (1024.0 * 1024.0)  AS DECIMAL(18, 2)) 
						AS "Espaço Total (MB)",    -- Tamanho total do container em MB
    CAST(C.USABLE_PAGES * T.PAGESIZE / (1024.0 * 1024.0)  AS DECIMAL(18, 2)) 
						AS "Espaço Usado (MB)",    -- Espaço usado no container em MB 
												   --(corresponde às páginas utilizáveis)
 /*
    NULLIF(C.TOTAL_PAGES, 0): Esta função substitui C.TOTAL_PAGES por NULL se o seu 
	valor for 0. Quando uma divisão é feita por NULL, o resultado da divisão também 
	será NULL em vez de um erro de divisão por zero.

    COALESCE(expressão,  0): Esta função retorna o primeiro valor não NULL em uma lista.
	Se o resultado da divisão (que pode ser NULL devido ao NULLIF) for NULL, COALESCE 
	garante que 0 seja retornado. Isso evita que a coluna contenha NULL nos resultados,
	tornando o relatório mais consistente e legível em casos incomuns de TOTAL_PAGES 
	igual a zero.
*/
    COALESCE(CAST((C.TOTAL_PAGES - C.USABLE_PAGES) * T.PAGESIZE / NULLIF(C.TOTAL_PAGES, 0) AS DECIMAL(18, 2)), 0) AS "Espaço Livre (MB)", -- Espaço livre no container em MB
    -- Tratamento para evitar divisão por zero no percentual de uso
    COALESCE(CAST((CAST(C.USABLE_PAGES AS DECIMAL(18, 2)) / NULLIF(C.TOTAL_PAGES, 0)) * 100 AS DECIMAL(5, 2)), 0) AS "Percentual de Uso" -- Percentual de espaço utilizado
FROM
    SYSIBMADM.CONTAINER_UTILIZATION C               -- Visão de administração que 
													-- fornece informações de utilização
													-- de containers
JOIN
    SYSCAT.TABLESPACES T ON C.TBSP_ID = T.TBSPACEID -- Junção com SYSCAT.TABLESPACES 
													-- para obter informações do 
													-- tablespace, como o tamanho da página
ORDER BY
    T.TBSPACE, C.CONTAINER_ID;                      -- Ordena por tablespace e ID do 
												    -- container