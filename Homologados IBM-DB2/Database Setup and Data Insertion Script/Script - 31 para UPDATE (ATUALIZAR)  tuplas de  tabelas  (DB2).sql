-- =====================================================================================
-- Nome do Script            : db2_Update_Tupla.sql
-- Autor do Script           : [Seu Nome/Nome da Instituição]
-- Data de Criação           : 2025-07-03
-- Data da Última Alteração  : 2025-07-17
-- SGBD                      : IBM DB2
-- Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
--
-- Dependências:
-- - Sistemas Operacionais   : Linux (RHEL, SLES), Windows Server, AIX.
-- - Arquitetura de CPU      : x86-64 (para Linux/Windows), POWER (para AIX).
-- - Requisitos mínimos      : 2 CPUs virtuais, 4 GB RAM, 2 GB de disco (mais espaço para dados).
-- - Privilégios necessários : Conexão com o banco de dados e permissão SELECT na visão 
--                             SYSIBMADM.CONTAINER_UTILIZATION.
--
-- Objetivo                 : Exercitar comandos DML.
--                           Neste script veremos a sintaxe geral para ALTERAR (UPDATE)
--                           informações em uma COLUNA de uma tabela no Banco de Dados.
-- =====================================================================================
--                                      Sintaxe DB2
-- =====================================================================================

UPDATE Nome_do_Schema.BOLETIM
   SET notan1  = 3.5              -- Atribuição direta de valor à coluna NOTAN1
   -- Observar que é possível, para o novo valor, utilizar expressões matemáticas.
      ,notan2  = notan2 + 2.5     -- Atualiza NOTAN2 com incremento de 2.5 ao valor atual
      ,notaaps = notaaps * 0.9    -- Atualiza NOTAAPS aplicando um redutor de 10% (multiplicação por 0.9)
 WHERE ra = 99999                 -- Filtro pelo número de RA (registro acadêmico)
   AND coddisciplina = 1231;      -- Filtro pela disciplina específica