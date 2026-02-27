/*
 * =====================================================================================
 * Nome do Script	: Exibir informações sobre Conteiners do DB2           
 * Autor			: [Seu Nome/Nome da Equipe]
 * Data de Criação	: 27 de junho de 2025
 * Data de Alteração: 27 de junho de 2025
 * Dependências		:
 * - CPU:   Não específica (depende da carga do servidor DB2)
 * - Cores: Não específica (depende da carga do servidor DB2)
 * - Sistemas 
     Operacionais   : Compatível com sistemas operacionais suportados pelo 
					  IBM DB2 (Windows, Linux, AIX, etc.)
 * - SGBD           : IBM DB2 for Linux, UNIX, and Windows (LUW)
 * - Versão do SGBD	: DB2 Community Edition v12.1 (Conforme db2level e db2licm -l)
 * =====================================================================================
 * Query: Verificar Uso e Estrutura Lógica de Espaço dos Tablespaces
 *
 * O que é um Tablespace?
 * -------------------------------------------------------------------------------------
 * Em IBM DB2, um tablespace é a área lógica de armazenamento onde tabelas, índices e
 * outros objetos de dados são armazenados. Eles são compostos por um ou mais contêineres
 * físicos que fornecem o espaço em disco.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações detalhadas sobre o uso de espaço e a estrutura de 
   contêineres para cada tablespace no banco de dados. 
   Ela inclui o tamanho total, espaço utilizado, espaço livre em Megabytes, 
   e o número de contêineres físicos associados a cada tablespace.
 *
 * Resultado:
 * - Nome do Tablespace      : Nome do tablespace.
 * - Tipo de Gerenciamento   : Método de gerenciamento de armazenamento (SMS, DMS, Automatic Storage).
 * - Tamanho Total (MB)      : O tamanho total alocado para o tablespace em Megabytes.
 * - Espaço Usado (MB)       : O espaço atualmente utilizado pelo tablespace em Megabytes.
 * - Espaço Livre (MB)       : O espaço disponível (livre) no tablespace em Megabytes.
 * - Número de Contêineres   : Quantidade de contêineres físicos atribuídos ao tablespace.
 *
 * Notas Importantes:
 * -------------------------------------------------------------------------------------
 * 1. Esta query combina informações da view de catálogo SYSCAT.TABLESPACES com a função
 *    de monitoramento SYSPROC.MON_GET_TABLESPACE.
 * 2. As colunas TBSP_TOTAL_PAGES, TBSP_USED_PAGES, TBSP_FREE_PAGES, TBSP_PAGE_SIZE,
 *    TBSP_ID, e TBSP_NUM_CONTAINERS foram confirmadas como válidas para a função
 *    SYSPROC.MON_GET_TABLESPACE na DB2 Community Edition v12.1.
 * 3. **Limitação da DB2 Community Edition:**
 * - Esta edição não licencia o "IBM DB2 Performance Management Offering".
 * - Portanto, funções de monitoramento mais detalhadas como
 * SYSPROC.MON_GET_TABLE_INFO, SYSPROC.MON_GET_INDEX_INFO e
 * SYSPROC.MON_GET_CONTAINER_DETAILS (para listar caminhos de contêineres)
 * NÃO ESTÃO DISPONÍVEIS via SQL nesta edição.
 * - Para obter os caminhos físicos dos contêineres e um uso de espaço mais granular
 * por objeto (tabela/índice), é necessário utilizar os comandos de linha do DB2,
 * como "db2 list tablespace containers for <TBSPACEID> show detail".
 * =====================================================================================
 */
SELECT
    TS.TBSPACE AS "Nome do Tablespace",
    CASE
        WHEN TS.TBSPACETYPE = 'S' THEN 'SMS'
        WHEN TS.TBSPACETYPE = 'D' THEN 'DMS'
        WHEN TS.TBSPACETYPE = 'A' THEN 'Automatic Storage'
        ELSE 'Desconhecido'
    END AS "Tipo de Gerenciamento",
    DECIMAL(M.TBSP_TOTAL_PAGES * M.TBSP_PAGE_SIZE / (1024.0 * 1024.0), 10, 2) AS "Tamanho Total (MB)",
    DECIMAL(M.TBSP_USED_PAGES * M.TBSP_PAGE_SIZE / (1024.0 * 1024.0), 10, 2)  AS "Espaço Usado (MB)",
    DECIMAL(M.TBSP_FREE_PAGES * M.TBSP_PAGE_SIZE / (1024.0 * 1024.0), 10, 2)  AS "Espaço Livre (MB)",
    M.TBSP_NUM_CONTAINERS AS "Número de Contêineres"
FROM
    SYSCAT.TABLESPACES AS TS
INNER JOIN
    TABLE(SYSPROC.MON_GET_TABLESPACE('', -1)) AS M
    ON TS.TBSPACEID = M.TBSP_ID
ORDER BY
    TS.TBSPACE;