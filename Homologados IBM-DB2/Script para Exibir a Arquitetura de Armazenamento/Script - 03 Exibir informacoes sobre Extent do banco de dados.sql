/*
 * =====================================================================================
 * Nome do Script : db2_space_allocation_report.sql
 * Autor do Script: [Seu Nome/Nome da Instituição]
 * Data de Criação: 2025-07-03
 * Data da Última Alteração: 2025-07-03
 * SGBD: IBM DB2
 * Versão do SGBD: DB2 Community Edition (compatível com v11.5 e posteriores)
 * 
 * Dependências:
 * - Sistemas Operacionais: Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise 
     Server), Windows Server, AIX.
 * - Processador: x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de Núcleos: 2 CPUs virtuais.
 * - Memória RAM Mínima: 4 GB.
 * - Espaço em Disco: 2 GB para instalação e espaço adicional para dados.
 * - Privilégios: Conexão com o banco de dados e SELECT em SYSCAT.TABLES, 
     SYSCAT.TABLESPACES.
 *
 * Objetivo:
 * -------------------------------------------------------------------------------------
 * Verificar detalhes de alocação de espaço de OBJETOS (Tabelas/Índices) no DB2.
 * Adaptado para DB2 Community Edition – estimativa de uso de espaço com base em 
   metadados.
 *
 * O que é um Tablespace, Extent e Página no DB2?
 * -------------------------------------------------------------------------------------
 * - Tablespace : Camada lógica de armazenamento que agrupa contêineres. Define o tamanho
 *                da página e o tamanho da extensão (extent).
 * - Extent     : Conjunto de páginas contíguas alocadas no disco. DB2 aloca espaço em
 *                extensões, não em páginas individuais.
 * - Página     : Menor unidade de E/S (entrada/saída) no DB2. Todos os dados são lidos
 *                ou gravados em páginas.
 *
 * Detalhes da Query:
 * -------------------------------------------------------------------------------------
 * Esta query estima o uso de espaço por objeto no banco (tabelas). Considera:
 * - Cardinalidade (CARD): Quantidade estimada de linhas na tabela.
 * - AVGCOLLEN: Tamanho médio da linha (em bytes).
 * - Páginas estimadas: calculadas dividindo o total de bytes pelo tamanho da página.
 * - Extents estimados: páginas necessárias dividido pelo tamanho da extensão.
 *
 * Notas importantes:
 * -------------------------------------------------------------------------------------
 * - CARD (SYSCAT.TABLES): Cardinalidade, ou seja, número estimado de linhas da tabela.
 * - AVGCOLLEN (SYSCAT.TABLES): Tamanho médio da linha da tabela em bytes.
 * - CEIL(): Função que arredonda um valor para cima (teto).
 * - SYSCAT: Schema padrão do DB2 que contém as views de catálogo (metadados do banco).
 * - SYSCAT.TABLES e SYSCAT.TABLESPACES: Views do catálogo localizadas no schema SYSCAT.
 *
 * – Nível de Isolamento:
 * -------------------------------------------------------------------------------------
 * - A query termina com `WITH UR` (Uncommitted Read) para evitar bloqueios e permitir
 *   leitura não isolada de dados do catálogo (somente leitura). Ideal para relatórios.
 *
 * Parâmetros:
 * - Nenhum.
 *
 * Resultado (saídas):
 * - Schema                        : Schema ao qual o objeto pertence.
 * - Nome do Objeto                : Nome da tabela.
 * - Tipo do Objeto                : Tipo do objeto ('T' para tabela).
 * - Nome do Tablespace            : Nome do tablespace onde o objeto está localizado.
 * - Tamanho da Página (KB)        : Tamanho da página de dados no tablespace.
 * - Tamanho do Extent (Páginas)   : Número de páginas por extensão.
 * - Páginas Estimadas             : Total de páginas estimadas usadas pelo objeto.
 * - Tamanho Estimado (MB)         : Estimativa do tamanho da tabela em Megabytes.
 * - Extents Alocadas (Estimado)   : Estimativa de quantas extensões seriam necessárias.
 *
 * =====================================================================================
 */
SELECT 
  TAB.TABSCHEMA                      AS "Schema",
  TAB.TABNAME                        AS "Nome do Objeto",
  TAB.TYPE                           AS "Tipo do Objeto",
  TBSP.TBSPACE                       AS "Nome do Tablespace",
  TBSP.PAGESIZE / 1024               AS "Tamanho da Página (KB)",
  TBSP.EXTENTSIZE                    AS "Tamanho do Extent (Páginas)",
  
  -- Soma do tamanho médio de todas as colunas da tabela (em bytes)
  CEIL((TAB.CARD * COL.TOTAL_AVGCOLLEN) / TBSP.PAGESIZE) AS "Páginas Estimadas",

  -- Tamanho estimado da tabela em MB
  DECIMAL((TAB.CARD * COL.TOTAL_AVGCOLLEN) / 1048576, 10, 2) AS "Tamanho Estimado do Objeto (MB)",

  -- Estimativa de extents alocadas
  CEIL(CEIL((TAB.CARD * COL.TOTAL_AVGCOLLEN) / TBSP.PAGESIZE) / TBSP.EXTENTSIZE) AS "Extents Alocadas (Estimado)"

FROM 
  SYSCAT.TABLES TAB
JOIN 
  SYSCAT.TABLESPACES TBSP
    ON TAB.TBSPACEID = TBSP.TBSPACEID
JOIN 
  (
    -- Subconsulta que agrega AVGCOLLEN por tabela e schema
    SELECT 
      TABSCHEMA,
      TABNAME,
      SUM(AVGCOLLEN) AS TOTAL_AVGCOLLEN
    FROM 
      SYSCAT.COLUMNS
    GROUP BY 
      TABSCHEMA, TABNAME
  ) COL
    ON TAB.TABSCHEMA = COL.TABSCHEMA AND TAB.TABNAME = COL.TABNAME

WHERE 
  TAB.TYPE = 'T'
  AND TAB.CARD > 0
  AND TAB.TABSCHEMA NOT LIKE 'SYS%'  -- Ignorar schemas de sistema
ORDER BY 
  "Tamanho Estimado do Objeto (MB)" DESC

WITH UR;
/*
WITH UR Significa: WITH Uncommitted Read
É um nível de isolamento que permite ler dados sem bloquear e sem esperar por locks.
Vantagens:
			Mais rápido para consultas de metadados.
			Evita contenção e esperas em ambientes concorrentes.
			Totalmente seguro para consultas no catálogo, pois essas tabelas são 
			somente leitura e autogerenciadas pelo DB2.
*/