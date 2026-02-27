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
 * Objetivo:
 * Exercitar instruções DML para DELETAR linhas (tuplas) de uma tabela do 
 * banco de dados utilizando subqueries com o operador IN da teoria dos conjuntos.
 *
 * --------------------------------------------------------------------------------------
 * Sintaxe IBM DB2
 * --------------------------------------------------------------------------------------
 * 1) Estabelecer conexão com o banco de dados e schema apropriado.
 * 2) Aplicar a instrução DELETE:
 *    DELETE FROM Nome_do_Schema.ALUNO
 * 3) Definir cláusulas WHERE com subconsulta:
 *    WHERE condição -- sempre utilizar restrições para evitar exclusão total da tabela.
 */

-- Exemplo de instrução adaptada para IBM DB2:
DELETE FROM Nome_do_Schema.ALUNO
WHERE ra IN (
    SELECT ra
    FROM Nome_do_Schema.ALUNO
    WHERE codcurso = '123'
);