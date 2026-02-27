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
    Objetivo	 	: CRIAR Views através de uma view já existente.
                      Neste script veremos a sintaxe geral para criar Views
				      no Banco de Dados, utilizando subqueries.
					  Uma view é uma representação virtual de uma ou mais tabelas que permite 
					  aos usuários executar consultas complexas em um conjunto de dados 
					  simplificado. 
					  Basicamente, uma view é uma consulta armazenada que é executada 
					  sempre que a view é acessada.
					  Quando criada uma view é armazenada no catálogo / dicionário de dados.
 --------------------------------------------------------------------------------------  
                                        Sintaxe Oracle
---------------------------------------------------------------------------------------	
*/
-- Definir a conexão, o usuário/schema alvo da ação.

-- Criação da view
-- Para diferenciar de outros objetos de dados, via de regra, utiliza-se o 
-- prefixo vw. Convém lembrar que na empresa a nomeação de objetos de dados depende do 
-- framework definido na empresa.
CREATE VIEW Nome_do_Schema.Historico_Segundo_Semestre
-- Selecionando as colunas e respectivos valores que farão parte da view
-- Perceba que neste script, estamos utilizando ALIAS de coluna.
AS 
SELECT  H."Registro do Aluno", 
        H."Nome do Aluno", 
        H."Nome da Disciplina", 
        H."Média Final"
FROM    Nome_do_Schema.vwHISTORICO H
WHERE   H."Média Final" >= 7.0;
