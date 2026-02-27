/*
 * =====================================================================================
 * Nome do Script 	: db2_manager_free_space_report.sql
 * Autor do Script	: [Seu Nome/Nome da Instituição]
 * Data de Criação	: 2025-07-03
 * Data da Última Alteração: 2025-07-04
 * SGBD: IBM DB2
 * Versão do SGBD	: DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências		:
 * - Sistemas 
	 Operacionais	: Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise 
     Server), Windows Server, AIX.
 * - Processador	: x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de 
     Núcleos		: 2 CPUs virtuais.
 * - Memória RAM 
	 Mínima			: 4 GB.
 * - Espaço em Disco: 2 GB para instalação e espaço adicional para dados.
 * - Privilégios: Conexão com o banco de dados e SELECT nas visões SYSCAT.TABLESPACES 
     e SYSIBMADM.TBSP_UTILIZATION.
 *
 *
 * O que são Tablespaces?
 * -------------------------------------------------------------------------------------
 * Um tablespace no IBM DB2 é uma unidade lógica de armazenamento que define como os
 * dados são armazenados no disco. Ele é composto por um ou mais contêineres 
   (diretórios ou arquivos) onde os dados reais são armazenados. Tablespaces permitem 
    agrupar objetos de banco de dados, como tabelas e índices, para gerenciar o espaço
	e otimizar o desempenho e a recuperação.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações sobre a configuração de gerenciamento de espaço dos
 * tablespaces no ambiente IBM DB2. Ela fornece detalhes sobre o tamanho da extensão
 * (EXTENTSIZE), que é a unidade básica de alocação de espaço no tablespace, e 
   informações sobre o auto-redimensionamento, que permite que o tablespace cresça 
   automaticamente.
 * Também são incluídas informações sobre o tamanho total e o espaço livre disponível
 * nos contêineres associados a cada tablespace, fornecendo uma visão abrangente do
 * espaço utilizado e disponível.
 *
 * Resultado:
 * - TABLESPACE_NAME    : O nome do tablespace.
 * - EXTENT_SIZE_PAGES  :
 *   Descrição    : O tamanho da extensão, em número de páginas. Esta é a
 *                  unidade de alocação de espaço dentro do tablespace.
 *                  Quando o DB2 aloca espaço, ele o faz em múltiplos deste
 *                  tamanho.
 * Medida       		: Número inteiro, representando a quantidade de páginas.
 *                        (Uma página padrão no DB2 é geralmente 4KB, mas pode
 *                         variar dependendo do tamanho da página do bufferpool
 *                         associado ao tablespace).
 * - AUTO_RESIZE_ENABLED:
 *   Descrição    : Indica se o tablespace pode aumentar seu tamanho
 *                  automaticamente quando necessário.
 * Medida       		: 'Sim' para habilitado, 'Não' para desabilitado.
 * - MAX_SIZE_KB        :
 *   Descrição    : O tamanho máximo que o tablespace pode atingir, em KB,
 *                  se AUTO_RESIZE_ENABLED estiver ativado.
 * Medida         : Número inteiro, em kilobytes. Retorna NULL se AUTO_RESIZE_ENABLED
 *                  for 'Não' ou se não houver limite máximo definido.
 * - TOTAL_SIZE_KB      :
 *   Descrição    : O tamanho total de todos os contêineres (arquivos/diretórios)
 *                  associados ao tablespace, em kilobytes. Representa o
 *                  espaço físico total alocado para o tablespace.
 * Medida         : Número decimal, em kilobytes.
 * - USED_SPACE_KB      :
 *   Descrição    : O espaço atualmente utilizado dentro do tablespace, em
 *                  kilobytes.
 * Medida       : Número decimal, em kilobytes.
 * - FREE_SPACE_KB      :
 *   Descrição    : O espaço livre disponível para uso dentro do tablespace,
 *                  em kilobytes. Calculado como TOTAL_SIZE_KB - USED_SPACE_KB.
 * Medida       : Número decimal, em kilobytes.
 * =====================================================================================
 */
SELECT
    TS.TBSPACEID 				AS "ID do Tablespace",      -- Identificador numérico do
														    -- tablespace
    TS.TBSPACE   				AS "Nome da Tablespace",    -- Nome do tablespace
    TS.EXTENTSIZE 				AS "Extent Size (Páginas)", -- Tamanho da extensão do 
														    -- tablespace em número de 
															-- páginas
    CASE TU.TBSP_AUTO_RESIZE_ENABLED                  -- Verifica se o tablespace tem 
													  -- auto-redimensionamento ativado
        WHEN 1 THEN 'Sim'                             -- 1 indica que o 
													  -- auto-redimensionamento está habilitado
        ELSE 'Não'
    END AS "Auto-Redimensionamento Habilitado",
    CASE TU.TBSP_MAX_SIZE                             -- Converte o tamanho máximo 
													  --(em páginas) para KB, se 
													  -- aplicável
        WHEN -1 THEN NULL                             -- -1 indica sem limite máximo 
													  -- para o tablespace
        ELSE TU.TBSP_MAX_SIZE * BP.PAGESIZE / 1024    -- Calcula o tamanho máximo em 
													  -- KB (TBSP_MAX_SIZE * PAGESIZE / 1024)
    END AS "Tamanho Máximo (KB)",
    CAST(TU.TBSP_TOTAL_SIZE_KB 	AS DECIMAL(18,2)) AS "Tamanho Total (KB)", -- Tamanho total
																		   -- do tablespace em KB
    CAST(TU.TBSP_USED_SIZE_KB 	AS DECIMAL(18,2)) AS "Espaço Usado (KB)",  -- Espaço usado do tablespace em KB
    CAST(TU.TBSP_FREE_SIZE_KB 	AS DECIMAL(18,2)) AS "Espaço Livre (KB)"   -- Espaço livre do tablespace em KB
FROM
    SYSCAT.TABLESPACES AS TS                          -- View do catálogo para informações de tablespaces
INNER JOIN
    SYSCAT.BUFFERPOOLS AS BP                          -- View do catálogo para informações de bufferpools (para PAGESIZE)
    ON TS.BUFFERPOOLID = BP.BUFFERPOOLID
INNER JOIN
    SYSIBMADM.TBSP_UTILIZATION AS TU                  -- View administrativa para utilização de tablespaces
    ON TS.TBSPACEID = TU.TBSP_ID                     -- Junção correta usando TBSPACEID e TBSP_ID
ORDER BY TS.TBSPACE	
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