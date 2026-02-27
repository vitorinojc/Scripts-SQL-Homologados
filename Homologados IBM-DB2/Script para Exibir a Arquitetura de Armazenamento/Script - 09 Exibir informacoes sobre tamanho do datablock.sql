/*
 * =====================================================================================
 * Nome do Script 		: db2_PageSize_report.sql
 * Autor do Script		: [Seu Nome/Nome da Instituição]
 * Data de Criação		: 2025-07-03
 * Data da Última Alteração: 2025-07-04
 * SGBD					: IBM DB2
 * Versão do SGBD		: DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas
	 Operacionais		: Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador		: x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
     Núcleos			: 2 CPUs virtuais.
 * - Memória RAM Mínima	: 4 GB.
 * - Espaço em Disco	: 2 GB para instalação e espaço adicional para dados.
 * - Privilégios		: Conexão com o banco de dados e SELECT nas visões
					  SYSCAT.TABLESPACES.
 * O que é Page Size?
 * -------------------------------------------------------------------------------------
 * Em IBM DB2, o "Page Size" (tamanho da página) é um conceito fundamental que
 * especifica o tamanho da unidade mínima de armazenamento em um tablespace. Diferente
 * do Oracle, onde DB_BLOCK_SIZE é um parâmetro de nível de banco de dados, em DB2
 * o tamanho da página é definido por tablespace. As páginas podem ter tamanhos como
 * 4KB, 8KB, 16KB ou 32KB. Este tamanho afeta a performance, a eficiência do uso de
 * espaço e as capacidades de armazenamento (como o número máximo de colunas e o
 * comprimento máximo da linha).
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna os tamanhos de página de todos os tablespaces configurados no
 * banco de dados IBM DB2.
 *
 * Resultado:
 * - Nome do Tablespace: O nome do tablespace.
 * - Tamanho da Página (Bytes): O valor do tamanho da página do tablespace em bytes.
 * =====================================================================================
 */
SELECT
    TBSPACE  AS "Nome do Tablespace",      -- Nome do tablespace
    PAGESIZE AS "Tamanho da Página (Bytes)" -- Tamanho da página do tablespace em bytes
FROM
    SYSCAT.TABLESPACES;                   -- Visão de catálogo que contém informações sobre tablespaces