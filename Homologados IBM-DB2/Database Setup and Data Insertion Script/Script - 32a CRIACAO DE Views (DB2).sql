/*  
 * =====================================================================================
 * Nome do Script            : db2_CreateView.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-17
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas Operacionais   : Linux (RHEL, SLES), Windows Server, AIX
 * - Arquitetura de CPU      : x86-64 (para Linux/Windows), POWER (para AIX)
 * - Requisitos mínimos      : 2 CPUs virtuais, 4 GB RAM, 2 GB de disco (mínimo)
 * - Privilégios necessários : Conexão com o banco de dados e permissão de SELECT nas tabelas 
 *                             ALUNO, BOLETIM, CURSO, DISCIPLINA
 *
 * Objetivo					 :
 *                    Criar uma VIEW no banco de dados DB2 utilizando subconsultas e joins explícitos.
 					  uma view é uma representação virtual de uma ou mais tabelas 
					  que permite aos usuários executar consultas complexas em 
					  um conjunto de dados simplificado. 
					  Basicamente, uma view é uma consulta armazenada que é 
					  executada sempre que a view é acessada.
					  Quando criada uma view é armazenada no catálogo / dicionário
					  de dados do DB2.
 *
 * Observação				 :
 * No DB2, as aspas duplas ("") são usadas para preservar letras maiúsculas/minúsculas
 * em identificadores. Sem aspas, o DB2 converte os nomes para maiúsculas.
 * --------------------------------------------------------------------------------------
 */

-- Exemplo de criação de VIEW no IBM DB2
-- Recomenda-se prefixar views com "VW" ou "VW_" para facilitar a identificação
-- Altere "NOME_DO_SCHEMA" pelo nome real do schema do banco

CREATE OR REPLACE VIEW NOME_DO_SCHEMA.VW_HISTORICO AS
SELECT  
    A.RA                                     AS "Registro do Aluno",
    A.NOMEALUNO                              AS "Nome do Aluno",
    D.NOMEDISCIPLINA                         AS "Nome da Disciplina",
    (0.40 * B.NOTAN1 + 0.60 * (0.90 * B.NOTAN2 + B.NOTAAPS)) 
                                             AS "Média Final"
FROM 
    NOME_DO_SCHEMA.ALUNO 		AS A
JOIN 
    NOME_DO_SCHEMA.BOLETIM 		AS B ON B.RA = A.RA
JOIN 
    NOME_DO_SCHEMA.DISCIPLINA 	AS D ON B.CODDISCIPLINA = D.CODDISCIPLINA
JOIN 
    NOME_DO_SCHEMA.CURSO 		AS C ON A.CODCURSO = C.CODCURSO
WHERE 
    C.CODCURSO = 120
    AND A.RA = 100021;

-- Fim do script