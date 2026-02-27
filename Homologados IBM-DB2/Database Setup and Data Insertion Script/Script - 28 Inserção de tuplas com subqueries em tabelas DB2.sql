/*
 * =====================================================================================
 * Nome do Script            : db2_SubQuery_Insert.sql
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
 * - Privilégios             : Conexão com o banco de dados e SELECT na visão SYSIBMADM.CONTAINER_UTILIZATION.
 *
 * Objetivo   : Exercitar comandos DML.
 * Neste script veremos a sintaxe geral para inserir linhas
 * (tuplas) em uma tabela no Banco de Dados, utilizando
 * subqueries, com uma restrição para a coluna mediabimestral.
 * ----------------------------------------------------------------------------------------------
 * Sintaxe para IBM DB2
 * ----------------------------------------------------------------------------------------------
 */

-- Criação de uma nova tabela
-- Adição de uma restrição CHECK para mediabimestral <= 10.00
CREATE TABLE [Nome do Schema].HISTORICO0224
(
    ra               INTEGER         NOT NULL,
    nomealuno        VARCHAR(100)    NOT NULL,
    nomedisciplina   VARCHAR(80)     NOT NULL,
    mediabimestral   DECIMAL(5,2)    NOT NULL,
    -- Restrição para garantir que mediabimestral não ultrapasse 10.00
    CONSTRAINT chk_mediabimestral CHECK (mediabimestral <= 10.00)
);

-- Inserir os dados na nova tabela utilizando um SELECT
INSERT INTO [Nome do Schema].HISTORICO0224 (ra, nomealuno, nomedisciplina, mediabimestral)
-- O resultado da consulta abaixo (Linhas 32 a 46 será inserida na tabela recem criada
SELECT  A.ra,
        A.nomealuno,
        D.nomedisciplina,
        -- Usando a função MIN para garantir que mediabimestral não ultrapasse 10.00
        -- Se o cálculo resultar em um valor maior que 10.00, ele será limitado a 10.00
        MIN((0.40 * B.notan1 + 0.60 * (0.90 * B.notan2 + B.notaaps)), 10.00) AS mediabimestral
FROM [Nome do Schema].ALUNO         AS A,
     [Nome do Schema].BOLETIM       AS B,
     [Nome do Schema].DISCIPLINA    AS D,
     [Nome do Schema].CURSO         AS C
-- Nas linhas 53 a 56, estamos estabelecendo a junção (IMPLICITA - SQL-89) das tabelas
-- declaradas nas linhas 47 a 50
WHERE B.ra = A.ra
  AND B.coddisciplina = D.coddisciplina
  AND A.codcurso = C.codcurso
-- Filtrando apenas o curso cujo código é 120
  AND A.codcurso = 120 -- No DB2, números não precisam de aspas
-- Colocando em ordem (classificando) pelo nome da Disciplina
-- Considerando que não acrescentamos nenhum parametro à cláusula ORDER BY
-- significa que por default a ordenação será ASCendente
ORDER BY D.nomedisciplina;
