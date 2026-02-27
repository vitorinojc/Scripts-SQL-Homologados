/*
 * =====================================================================================
 * Nome do Script : db2_space_allocation_report.sql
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
 * - Privilégios: Conexão com o banco de dados e SELECT em SYSCAT.TABLESPACES.
 *
 * Objetivo:
 * -------------------------------------------------------------------------------------
 * Verificar o Tamanho da Página (Page Size) para todos os tablespaces no IBM DB2.
 * Esta query é fundamental para entender a menor unidade de E/S que o DB2 utiliza.
 *
 * O que é um Tablespace, Extent e Página no DB2?
 * -------------------------------------------------------------------------------------
 * - Tablespace : Camada lógica de armazenamento que agrupa contêineres. Define o 
     tamanho da página (PAGESIZE) e o tamanho da extensão (EXTENTSIZE).
 * - Extent     : Conjunto de páginas contíguas alocadas no disco. DB2 aloca espaço 
     em extensões, não em páginas individuais.
 * - Página     : Menor unidade de E/S (entrada/saída) no DB2. Todos os dados são 
     lidos ou gravados em páginas. O tamanho da página é definido no tablespace.
 *
 * Detalhes da Query:
 * -------------------------------------------------------------------------------------
 * Esta query consulta a view de catálogo SYSCAT.TABLESPACES para obter
 * os nomes dos tablespaces e seus respectivos tamanhos de página.
 *
 * Comentários Inline:
 * -------------------------------------------------------------------------------------
 * - TBSPACE (SYSCAT.TABLESPACES): Nome do tablespace.
 * - PAGESIZE (SYSCAT.TABLESPACES): Tamanho da página do tablespace em bytes.
 * - SYSCAT: Schema padrão do DB2 que contém as views de catálogo (metadados do banco).
 * - SYSCAT.TABLESPACES: View do catálogo que contém informações sobre os tablespaces.
 *
 * Importante – Nível de Isolamento:
 * -------------------------------------------------------------------------------------
 * - A query termina com `WITH UR` (Uncommitted Read) para evitar bloqueios e permitir
 * leitura não isolada de dados do catálogo (somente leitura). Ideal para relatórios.
 *
 * Parâmetros:
 * - Nenhum.
 *
 * Resultado (saídas):
 * - TBSPACE_NAME: Nome do tablespace.
 * - PAGE_SIZE   : O tamanho de cada página em bytes para o respectivo tablespace.
 *
 * =====================================================================================
 */
SELECT
    TBSPACE 	AS "Nome da Tablespace", -- Nome do tablespace, uma unidade lógica de 
							             -- armazenamento.
    PAGESIZE 	AS "Tamanho da Página"   -- Tamanho da página em bytes para este tablespace. É a menor unidade de E/S do Db2.
FROM
    SYSCAT.TABLESPACES         		 -- View do catálogo do Db2 que armazena 
									 -- informações sobre todos os tablespaces.
WITH UR;                       		 -- Nível de isolamento Uncommitted Read para 
									 -- leituras não bloqueantes do catálogo.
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