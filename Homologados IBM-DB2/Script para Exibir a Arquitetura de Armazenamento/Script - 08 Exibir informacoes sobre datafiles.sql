/*
 * =====================================================================================
 * Nome do Script 		: db2_DataFiles_report.sql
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
					      SYSIBMADM.TBSP_UTILIZATION e SYSIBMADM.CONTAINER_UTILIZATION.
 *
 * O que são Contêineres de Tablespace (Containers)?
 * -------------------------------------------------------------------------------------
 * No IBM DB2, os "datafiles" do Oracle são análogos aos **contêineres de tablespace**.
 * Contêineres são os objetos físicos que armazenam os dados de um tablespace em disco,
 * podendo ser diretórios, arquivos ou dispositivos brutos. Cada contêiner é associado
 * a um tablespace, que é uma unidade lógica de armazenamento que agrupa objetos de
 * banco de dados, como tabelas e índices.
 *
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações sobre os contêineres de tablespace do banco de dados,
 * incluindo o caminho completo do contêiner, o tamanho total em páginas que cada 
   contêiner possui e o nome do tablespace ao qual o contêiner está associado. Isso é 
   útil para monitorar o uso de espaço e a estrutura de armazenamento do banco de dados DB2.
 *
 * Resultado:
 * CONTAINER_PATH:
 * 					Descrição: O caminho completo do arquivo físico ou diretório que 
					           compõe o contêiner.
 * 					Medida   : É uma string (texto) que representa o local e o nome do 
							   contêiner
 * no sistema de arquivos do servidor.
 * TOTAL_PAGES:
 * 					Descrição: Representa o número total de páginas (pages) no contêiner.
 * 					Medida	 : O valor na coluna TOTAL_PAGES é a quantidade de páginas 
							   que o contêiner contém, não são endereços. Cada página é
							   a unidade mínima de armazenamento no IBM DB2. 
							   O tamanho de cada página é definido no momento da criação
							   do tablespace e pode ser de 4 KB, 8 KB, 16 KB ou 32 KB, 
							   dependendo da configuração do banco de dados e do tipo de
							   tablespace (SYSTEM TEMPORARY, USER TEMPORARY, REGULAR, 
							   LONG, LOB, ou XML).
 * 							   Por exemplo, se o tamanho de página no seu tablespace 
							   for 4 KB, e o valor em TOTAL_PAGES for 1000, isso 
							   significa que o contêiner contém 1000 * 4 KB = 4 MB 
							   de dados.
 * TBSP_NAME:
 *  				Descrição : O nome do tablespace ao qual o contêiner pertence.
 *
 */

SELECT
    T2.CONTAINER_NAME   AS "Caminho do Contêiner", -- Nome completo (caminho) do 
												   -- contêiner físico
    T2.TOTAL_PAGES      AS "Total de Páginas",     -- Quantidade total de páginas 
												   -- no contêiner
    T1.TBSP_NAME        AS "Nome da Tablespace"    -- Nome do tablespace ao qual o 
												   -- contêiner pertence
FROM
    SYSIBMADM.TBSP_UTILIZATION T1,                 -- Visão que contém informações 
												   -- sobre a utilização dos tablespaces
    SYSIBMADM.CONTAINER_UTILIZATION T2             -- Visão que contém informações 
												   --sobre a utilização dos contêineres
WHERE
    T1.TBSP_ID = T2.TBSP_ID                        -- Junção entre as duas visões 
												   -- pelo ID do tablespace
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