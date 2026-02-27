/*
 * =====================================================================================
 * Nome do Script		: Exibir Detalhes dos Tablespaces
 * Autor				: [Seu Nome/Nome da Equipe]
 * Data de Criação		: 26 de junho de 2025
 * Data de Alteração	: 26 de junho de 2025
 * Dependências:
 * - CPU				: Qualquer arquitetura compatível com IBM DB2
 * - Cores				: Recomendado 2+ núcleos
 * - Sistemas 
     Operacionais		: Compatível com sistemas operacionais suportados pelo IBM DB2
						  (Windows, Linux, AIX, etc.)
 * - SGBD				: IBM DB2 for Linux, UNIX, and Windows (LUW)
 * - Versão do SGBD		: DB2 9.7 ou superior (as views utilizadas são geralmente 
						  consistentes)
 * =====================================================================================
 
 * O que é um Tablespace?
 * -------------------------------------------------------------------------------------
 * Em IBM DB2, um tablespace é uma área de armazenamento dentro de um banco de dados
 * onde as tabelas, índices e outros objetos de banco de dados são armazenados.
 * Tablespaces podem ser gerenciados pelo sistema (SMS), gerenciados pelo usuário (DMS),
 * ou auto-gerenciados (automatic storage tablespaces).
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações sobre todos os tablespaces no banco de dados DB2, 
 * incluindo seu nome, tipo de gerenciamento de armazenamento e tipo de conteúdo.
 *
 * Resultado:
 * - Nome do Tablespace      : Nome do tablespace.
 * - ID do Tablespace        : Identificador numérico do tablespace.
 * - Tipo de Gerenciamento   : Método de gerenciamento de armazenamento 
							   (SMS, DMS, Automatic Storage).
							   SMS é um tipo de armazenamento que é gerenciado pelo
							   sistema de arquivo do Sistema Operacional. Neste tipo
							   o DB2 manda instruções de gravação e recuperação de 
							   dados diretamente ao sistema de arquivos. É mais fácil
							   de configurar, ideal para tablespaces temporárias, 
							   contudo é menos eficiente em IO de grandes volumes
			
							   DMS é gerenciado diretamento pelo DB2. O DB2 aloca 
							   e organiza extents em arquivos predefinidos; tem controle fino 
							   sobre o espaço.Tem melhor desempenho para grandes tabelas
							   contudo, requer planejamento e gerenciamento mais manual
							   
							   Automatic Storage (AS) o DB2 gerencia automaticamente os arquivos
							   do DMS, com crescimento automático. DB2 decide onde e como criar os 
							   arquivos de tablespace com base nos storage paths definidos na 
							   criação do banco. A vantagem é que Reduz necessidade de gerenciamento
							   manual; Ideal para ambientes com múltiplos discos/volumes
							   e Permite crescimento automático e mais simples
							   
 * - Tipo de Conteúdo        : Classificação do conteúdo (e.g., REGULAR, LARGE, 
							   TEMPORARY).
 * - Tamanho da Página (KB)  : Tamanho das páginas do tablespace em KB.
 * Notas                     : Estas informações são extraídas da view do catálogo 
							   SYSCAT.TABLESPACES.
 * =====================================================================================
 */
SELECT
    TBSPACE 	AS "Nome do Tablespace",        	-- Nome do tablespace
    TBSPACEID 	AS "ID   do Tablespace",        	-- Identificador numérico do 
													-- tablespace
    CASE
        WHEN TBSPACETYPE = 'S' THEN 'SMS'      		-- System Managed Space
        WHEN TBSPACETYPE = 'D' THEN 'DMS'      		-- Database Managed Space
        WHEN TBSPACETYPE = 'A' THEN 'Automatic Storage' -- Automatic Storage
        ELSE 'Desconhecido'
    END AS "Tipo de Gerenciamento",            		-- Tipo de gerenciamento de 
													-- armazenamento
    CASE
        WHEN DATATYPE = 'R' THEN 'REGULAR'     		-- Regular data
        WHEN DATATYPE = 'L' THEN 'LARGE'       		-- Large object data
        WHEN DATATYPE = 'U' THEN 'USER TEMPORARY' 	-- User temporary data
        WHEN DATATYPE = 'S' THEN 'SYSTEM TEMPORARY' -- System temporary data
        WHEN DATATYPE = 'X' THEN 'LONG'        		-- Long field data
        ELSE 'Outro'
    END AS "Tipo de Conteúdo",                 		-- Tipo de conteúdo armazenado
    PAGESIZE / 1024 AS "Tamanho da Página (KB)" 	-- Tamanho da página em KB
FROM
    SYSCAT.TABLESPACES                         		-- View do catálogo do DB2 para 
													-- tablespaces
ORDER BY
    TBSPACE;