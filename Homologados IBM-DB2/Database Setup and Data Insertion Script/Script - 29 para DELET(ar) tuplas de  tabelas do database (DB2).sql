/*
 * =====================================================================================
 * Nome do Script            : db2_Delete_Tupla.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-17
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas Operacionais   : Linux (RHEL, SLES), Windows Server, AIX.
 * - Arquitetura de CPU      : x86-64 (para Linux/Windows), POWER (para AIX).
 * - Requisitos mínimos      : 2 CPUs virtuais, 4 GB RAM, 2 GB de disco (mais espaço para dados).
 * - Privilégios necessários : Conexão com o banco de dados e permissão SELECT na visão 
 *                             SYSIBMADM.CONTAINER_UTILIZATION.
 *
 * Objetivo                 : Exercitar instruções DML para DELETAR linhas (tuplas) de uma tabela
 *                            em um banco de dados DB2.
 * 
 * ------------------------------------------------------------------------------------
 *                              Sintaxe DB2 (DELETE)
 * ------------------------------------------------------------------------------------
 * 1) O SCHEMA/USUÁRIO deve ser especificado de forma qualificada no nome da tabela.
 * 2) Recomenda-se sempre utilizar cláusula WHERE para evitar a exclusão de todas as tuplas.
 *
 * Exemplo:
 * DELETE FROM <schema>.ALUNO
 * WHERE ra = <valor>;
 *
 * ------------------------------------------------------------------------------------
 */

-- Exclusão de uma tupla específica com RA 100061 da tabela ALUNO no schema informado.
DELETE FROM AulaDB.ALUNO
WHERE ra = 100061;
