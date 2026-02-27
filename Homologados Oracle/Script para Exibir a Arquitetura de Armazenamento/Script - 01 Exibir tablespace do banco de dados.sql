/* 
 * =====================================================================================
 * Query 2: Verificar Detalhes dos Tablespaces
 * 
 * O que é um Tablespace?
 * -------------------------------------------------------------------------------------
 * Um tablespace é a maior unidade lógica de armazenamento no Oracle Database, composto
 * por um ou mais datafiles. É nele que os segmentos (como tabelas e índices) residem.
 * Tablespaces podem ser de diferentes tipos: permanentes (para dados normais), 
   temporários(para operações temporárias), e de undo (para operações de rollback).
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query exibe informações sobre todos os tablespaces no banco de dados, incluindo
 * seu nome, status, tipo de conteúdo e método de gestão de extensões.
 * 
 * Resultado:
 * - Nome do Tablespace : Nome do tablespace.
 * - Status				: Status do tablespace (online, offline, read only).
 * - Tipo de Conteúdo	: Tipo de conteúdo armazenado (permanente, temporário, undo).
 * - Gestão de Extensões: Método de gerenciamento de extensões (local, dicionário).
 * Notas				: Estas informações são extraidas de Views que fazem parte do
                          dicionário de dados do Oracle Database.
 * =====================================================================================
 */

SELECT 
    t.tablespace_name 	AS "Nome do Tablespace", -- Nome do tablespace
    t.status 			AS "Status",             -- Status do tablespace (online/offline)
    t.contents 			AS "Tipo de Conteúdo",   -- Tipo de conteúdo: permanentes, temporários, undo
    t.extent_management AS "Gestão de Extensões" -- Tipo de gerenciamento de extents: local/uniforme
FROM 
    dba_tablespaces t -- View que contém informações sobre todos os tablespaces
ORDER BY 
    t.tablespace_name;