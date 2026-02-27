/*
 * =====================================================================================
 * Nome do Script            : db2_drop_database.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-17
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas
 * Operacionais              : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador             : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 * Núcleos                   : 2 CPUs virtuais.
 * - Memória RAM Mínima      : 4 GB.
 * - Espaço em Disco         : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios             : Conexão com o banco de dados e SELECT nas visões de catálogo (SYSCAT.TABLESPACES, SYSIBMADM.DBPATHS, SYSCAT.CONTAINERS).
 *
 * Objetivo                   : Apresentar o processo para "dropar" um banco de dados no IBM DB2 Community Edition e fornecer comandos para gerenciamento.
 * Justificativa              : Ao contrário do Oracle, onde o comando 'DROP DATABASE' via RMAN remove fisicamente os arquivos,
 * no IBM DB2, especialmente na Community Edition, o comando 'DROP DATABASE' via SQL ou CLP
 * remove o banco de dados do catálogo, mas os diretórios de dados devem ser removidos manualmente do sistema de arquivos.
 * Este script visa demonstrar as etapas e fornecer consultas para identificar os caminhos dos arquivos.
 *
 * As consultas de catálogo podem ser executadas no DB2 Data Studio ou via CLP.
 * Os comandos administrativos (DEACTIVATE, FORCE, DROP DATABASE) são tipicamente executados via CLP.
 *
 * Data                       : 2025-07-19
 *
 * O processo para "dropar" um banco de dados DB2 envolve os seguintes passos:
 * 1. Desativar o banco de dados (se estiver ativo e houver conexões):
 * DEACTIVATE DATABASE <nome_do_banco_de_dados>; (Executar via CLP)
 * 2. Forçar a desconexão de todas as aplicações (se necessário):
 * FORCE APPLICATION ALL; (Executar via CLP)
 * 3. Dropar o banco de dados (remove a entrada do catálogo e objetos lógicos):
 * DROP DATABASE <nome_do_banco_de_dados>; (Executar via CLP)
 * 4. Remover os diretórios físicos do banco de dados manualmente no sistema operacional.
 * Para encontrar a localização desses arquivos, utilize as consultas abaixo enquanto o banco de dados estiver ativo.
 *
 * Nota: O comando 'DROP DATABASE' no DB2 é uma operação destrutiva e irreversível.
 * Certifique-se de ter backups adequados e de que realmente deseja remover o banco de dados.
 *
--*/

-- =====================================================================================
-- Consultas para Identificação de Caminhos de Arquivos (Executar no Data Studio ou CLP)
-- Equivalente a v$datafile, v$logfile, v$controlfile no Oracle.
-- Execute essas consultas ANTES de dropar o banco de dados para identificar os diretórios a serem removidos manualmente.
-- =====================================================================================

---
## Identificar os Caminhos dos Dados do Banco de Dados
-- Esta consulta mostra o caminho raiz onde os arquivos do banco de dados estão armazenados.
-- Equivalente a uma visão mais abrangente dos datafiles, controlfiles e logfiles em Oracle.
SELECT
    PATH AS "Caminho_do_Banco_de_Dados" -- O caminho completo onde o banco de dados está localizado
FROM
    SYSIBMADM.DBPATHS
WHERE
    TYPE = 'DBPATH'; -- Filtra para obter o caminho principal do banco de dados

---
## Informações de Tablespaces e Containers
-- Esta consulta mostra os tablespaces e os containers associados a eles, incluindo seus caminhos e uso.
-- Isso é análogo a obter informações detalhadas sobre os segmentos e extents no Oracle,
-- e a localização dos arquivos de dados dentro de cada tablespace.
SELECT
    TBS.TBSPACE_NAME AS "Nome_Tablespace",       -- Nome do tablespace
    CONT.CONTAINER_NAME AS "Nome_Container",     -- Nome do container (caminho do diretório ou nome do dispositivo)
    CONT.CONTAINER_TYPE AS "Tipo_Container",     -- Tipo de container (PATH para diretório, FILE para arquivo, DEVICE para dispositivo bruto)
    CONT.TOTAL_PAGES AS "Total_Paginas",         -- Número total de páginas no container
    CONT.USABLE_PAGES AS "Paginas_Uteis",        -- Número de páginas utilizáveis no container
    CONT.USED_PAGES AS "Paginas_Usadas",         -- Número de páginas usadas no container
    CONT.FREE_PAGES AS "Paginas_Livres",         -- Número de páginas livres no container
    TBS.PAGE_SIZE AS "Tamanho_Pagina_Bytes",     -- Tamanho da página do tablespace em bytes
    CONT.CONTAINER_PATH AS "Caminho_Completo_Container" -- Caminho completo do container
FROM
    SYSCAT.TABLESPACES AS TBS,                   -- Visão do catálogo para tablespaces
    SYSCAT.CONTAINERS AS CONT                    -- Visão do catálogo para containers
WHERE
    TBS.TBSPACE_ID = CONT.TBSPACE_ID             -- Junção entre tablespaces e containers
ORDER BY
    TBS.TBSPACE_NAME, CONT.CONTAINER_NAME;

---
## Visualizar Extent Size dos Tablespaces
-- Esta consulta retorna o tamanho do extent para cada tablespace.
-- O extent size é crucial para entender como o espaço é alocado dentro de um tablespace no DB2.
SELECT
    TBSPACE_NAME AS "Nome_Tablespace",      -- Nome do tablespace
    EXTENTSIZE AS "Tamanho_Extent_Paginas"  -- Tamanho do extent em número de páginas
FROM
    SYSCAT.TABLESPACES;

-- =====================================================================================
-- Comandos Administrativos (Preferencialmente via CLP)
-- ATENÇÃO: Estes comandos são destrutivos e devem ser usados com extrema cautela!
-- =====================================================================================

---
## Desativar o Banco de Dados (Opcional, mas recomendado se houver conexões ativas)
-- Este comando desativa um banco de dados específico, liberando recursos e caches.
-- Substitua `<nome_do_banco_de_dados>` pelo nome real do banco de dados que deseja desativar.
-- Execute no terminal ou prompt de comando (CLP):
-- db2 DEACTIVATE DATABASE <nome_do_banco_de_dados>

---
## Forçar Aplicações a se Desconectarem (Opcional, se o desativar não for suficiente)
-- Este comando força a desconexão de todas as aplicações que estão conectadas ao banco de dados.
-- Use com cautela, pois isso pode interromper operações em andamento.
-- Execute no terminal ou prompt de comando (CLP):
-- db2 FORCE APPLICATION ALL

---
## Dropar o Banco de Dados
-- Este comando remove o banco de dados do catálogo do DB2 e exclui todos os objetos lógicos (tabelas, índices, etc.) associados a ele.
-- No entanto, **não remove os arquivos físicos do sistema operacional automaticamente**.
-- Substitua `<nome_do_banco_de_dados>` pelo nome real do banco de dados que deseja dropar.
-- Execute no terminal ou prompt de comando (CLP):
-- db2 DROP DATABASE <nome_do_banco_de_dados>

-- =====================================================================================
-- Etapa Manual Pós-DROP (Executar no Sistema Operacional)
-- =====================================================================================

-- Após executar o comando 'DROP DATABASE' via CLP, você **DEVE** remover os diretórios físicos
-- do banco de dados do sistema de arquivos manualmente.
-- Os caminhos podem ser encontrados usando as consultas de identificação de caminhos acima.
-- Exemplo de comando no Linux (adapte para seu SO e o caminho correto):
-- rm -rf /caminho/do/diretorio/do/banco_de_dados/<nome_do_banco_de_dados>
-- No Windows, use o Explorer ou o comando `rmdir /s /q` no prompt de comando.