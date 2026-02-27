/*
 * =====================================================================================
 * Nome do Script            : db2_Page_Size_report.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-17
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas
 *   Operacionais            : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador             : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 *   Núcleos                 : 2 CPUs virtuais.
 * - Memória RAM Mínima      : 4 GB.
 * - Espaço em Disco         : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios             : Conexão com o banco de dados e SELECT na visão SYSCAT.TABLESPACES.
 *
 * O que é PAGE_SIZE (Tamanho da Página)?
 * -------------------------------------------------------------------------------------
 * No IBM DB2, o PAGE_SIZE (tamanho da página) é o equivalente ao DB_BLOCK_SIZE do Oracle.
 * Ele especifica o tamanho da unidade mínima de armazenamento em uma tablespace,
 * em bytes. Este tamanho é crucial para a performance e a eficiência do uso de
 * espaço no banco de dados, afetando como os dados são lidos e gravados.
 * O tamanho da página é definido no momento da criação da tablespace e pode variar
 * entre diferentes tablespaces dentro do mesmo banco de dados (por exemplo, 4KB, 8KB, 16KB, 32KB).
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações sobre o tamanho da página (PAGE_SIZE) para cada
 * tablespace no banco de dados DB2. Diferente do Oracle, onde o DB_BLOCK_SIZE
 * é um parâmetro global, no DB2, o tamanho do bloco (page size) é específico para
 * cada tablespace.
 *
 * Resultado:
 * - TBSPACE: O nome da tablespace.
 * - PAGESIZE: O tamanho da página da tablespace em bytes.
 * - CREATE_TIME: A data e hora de criação da tablespace.
 * =====================================================================================
 */

SELECT
    TBSPACE      AS "Nome da Tablespace", -- Nome da tablespace
    PAGESIZE     AS "Tamanho da Página (Bytes)", -- Tamanho da página da tablespace em bytes
    CREATE_TIME  AS "Data de Criação" -- Data e hora de criação da tablespace
FROM
    SYSCAT.TABLESPACES; -- View de catálogo que contém informações sobre as tablespaces