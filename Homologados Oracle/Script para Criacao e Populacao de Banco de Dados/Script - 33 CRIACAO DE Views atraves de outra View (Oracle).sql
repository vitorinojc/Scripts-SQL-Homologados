/* 
   Cursos	     	: CST em Análise e Desenvolvimento de Sistemas
					  CST em Sistemas para Internet
			          BEL em Sistemas de Informação
			          BEL em Ciência da Computação
			          CST em BIG DATA
    Disciplina   	: Banco de Dados
    Objetivo	 	: CRIAR Views através de uma view já existente.
                      Neste script veremos a sintaxe geral para criar Views
				      no Banco de Dados, utilizando subqueries.
					  Uma view é uma representação virtual de uma ou mais tabelas que permite 
					  aos usuários executar consultas complexas em um conjunto de dados 
					  simplificado. 
					  Basicamente, uma view é uma consulta armazenada que é executada 
					  sempre que a view é acessada.
					  Quando criada uma view é armazenada no catálogo / dicionário de dados.
    Data			: 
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
