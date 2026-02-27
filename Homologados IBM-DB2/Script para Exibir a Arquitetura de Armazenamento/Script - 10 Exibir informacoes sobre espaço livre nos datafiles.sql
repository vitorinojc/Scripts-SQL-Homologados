/*
 * =====================================================================================
 * Nome do Script 		: db2_TablespaceSpace_report.sql
 * Autor do Script		: [Seu Nome/Nome da Instituição]
 * Data de Criação		: 2025-07-03
 * Data da Última Alteração: 2025-07-17 -- Data atualizada para refletir a correção final (com tratamento de erro)
 * SGBD					: IBM DB2
 * Versão do SGBD		: DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas 
     Operacionais		: Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador		: x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 *   Núcleos			: 2 CPUs virtuais.
 * - Memória RAM Mínima	: 4 GB.
 * - Espaço em Disco	: 2 GB para instalação e espaço adicional para dados.
 * - Privilégios		: Conexão com o banco de dados e SELECT nas visões
 * SYSCAT.TABLESPACES e SYSIBMADM.TBSP_UTILIZATION.
 *
 * O que é Espaço Livre?
 * -------------------------------------------------------------------------------------
 * O espaço livre no IBM DB2 refere-se ao espaço não utilizado dentro dos tablespaces.
 * Compreender o espaço livre disponível é crucial para o gerenciamento eficaz do
 * armazenamento e para evitar problemas de falta de espaço.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query fornece informações detalhadas sobre o espaço total, utilizado e livre
 * para cada tablespace, em termos de páginas, combinando metadados e estatísticas
 * de utilização, com tratamento para evitar divisão por zero.
 *
 * Resultado:
 * - TBSPACE		    : O nome do tablespace.
 * - PAGESIZE		    : O tamanho da página do tablespace em bytes.
 * - TBSP_TOTAL_PAGES	: O número total de páginas disponíveis no tablespace.
 * - TBSP_USED_PAGES	: O número de páginas utilizadas no tablespace.
 * - TBSP_FREE_PAGES	: O número de páginas livres disponíveis no tablespace.
 * - PCT_USED		    : A porcentagem de páginas utilizadas no tablespace (0.00% se total for zero).
 * - PCT_FREE		    : A porcentagem de páginas livres disponíveis no tablespace (0.00% se total for zero).
 *
 * Notas:
 * Tablespaces no DB2 são áreas de armazenamento lógicas que contêm objetos do banco
 * de dados, como tabelas e índices. Eles são compostos por containers, que são
 * arquivos físicos ou diretórios no sistema de arquivos. A alocação e o controle
 * do espaço são gerenciados em nível de página dentro do tablespace.
 *
 * Esta query utiliza um JOIN entre SYSCAT.TABLESPACES (para metadados como nome
 * e tamanho da página) e SYSIBMADM.TBSP_UTILIZATION (para estatísticas de uso
 * como total, usado e páginas livres). 
 * A inclusão de COALESCE e NULLIF garante
 * que divisões por zero sejam tratadas graciosamente, retornando 0.00% em vez
 * de um erro. O conceito de 'fragmentos' e 'blocos livres por datafile' do Oracle
 * não se aplica diretamente ao modelo de armazenamento do DB2 desta mesma forma.
 * =====================================================================================
 */

SELECT
    T.TBSPACE 			AS "Nome da Tablespace",            -- Nome do tablespace (da SYSCAT.TABLESPACES)
    T.PAGESIZE 			AS "Tamanho da Página (bytes)",    -- Tamanho da página do tablespace (da SYSCAT.TABLESPACES)
    TU.TBSP_TOTAL_PAGES AS "Total de Páginas",     -- Número total de páginas disponíveis (da SYSIBMADM.TBSP_UTILIZATION)
    TU.TBSP_USED_PAGES 	AS "Páginas Utilizadas",   -- Número de páginas utilizadas (da SYSIBMADM.TBSP_UTILIZATION)
    TU.TBSP_FREE_PAGES 	AS "Páginas Livres",       -- Número de páginas livres (da SYSIBMADM.TBSP_UTILIZATION)
    COALESCE(DECIMAL((FLOAT(TU.TBSP_USED_PAGES) / NULLIF(TU.TBSP_TOTAL_PAGES, 0)) * 100, 5, 2), 0.00) AS "Pct. Utilizado (%)", -- Porcentagem de páginas utilizadas, com tratamento para divisão por zero
    COALESCE(DECIMAL((FLOAT(TU.TBSP_FREE_PAGES) / NULLIF(TU.TBSP_TOTAL_PAGES, 0)) * 100, 5, 2), 0.00) AS "Pct. Livre (%)"      -- Porcentagem de páginas livres, com tratamento para divisão por zero
/*
NULLIF(TU.TBSP_TOTAL_PAGES, 0): Esta função verifica se TU.TBSP_TOTAL_PAGES é igual a 0.
Se for, ela retorna NULL; caso contrário, retorna o valor de TU.TBSP_TOTAL_PAGES. 
Uma divisão por NULL não gera um erro, mas sim um resultado NULL.

COALESCE(..., 0.00): Esta função é usada em conjunto com NULLIF. Se a expressão dentro 
do COALESCE (que é o cálculo da porcentagem) resultar em NULL (devido à divisão por 
NULLIF(0)), COALESCE substituirá esse NULL por 0.00. Isso garante que você sempre veja 
um valor numérico (0.00%) em vez de NULL ou um erro em caso de TBSP_TOTAL_PAGES 
ser zero.
*/
FROM
    SYSCAT.TABLESPACES T            -- Alias 'T' para  SYSCAT.TABLESPACES
JOIN
    SYSIBMADM.TBSP_UTILIZATION TU   -- Alias 'TU' para SYSIBMADM.TBSP_UTILIZATION
ON
    T.TBSPACEID = TU.TBSP_ID        -- Condição de JOIN usando o ID do tablespace
ORDER BY
    T.TBSPACE                       -- Ordena os resultados pelo nome do tablespace
WITH UR; -- Nível de isolamento Uncommitted Read para evitar bloqueios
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