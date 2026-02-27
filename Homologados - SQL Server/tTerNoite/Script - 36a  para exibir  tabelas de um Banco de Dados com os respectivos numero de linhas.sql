/* Dado o script a seguir, crie uma Query que exiba o ra, nomealuno, nomecurso,
   nomedisciplina, notaaps para os alunos cujo codigo de curso = 121
 FMU - Faculdades Metropolitanas Unidas
   Cursos	  : CST em Análise e Desenvolvimentão de Sistemas
                CST em Sistemas para Internet
			    CST em BIG DATA
			    CST em Gestão da Tecnologia da Informação
			    BEL em Sistemas de Informação
			    BEL em Ciência da Computação
    Disciplina: Banco de Dados
    Objetivo  : Exibir todas as tabelas e respectivos numero de linhas de um BANCO DE DADOS com a totalizaçao
	            Estas informações são extraidas das Views do Catálogo de dados
				Nesta solução, utilizamos uma CTE que é a sigla para Common Table Expression, é um recurso disponível 
				em SQL que permite criar uma tabela temporária dentro de uma consulta. A principal diferença entre uma CTE
				e uma tabela comum é que a CTE não é armazenada fisicamente no banco de dados. Em vez disso, ela é criada 
				dinamicamente toda vez que a consulta que a utiliza é executada.
				As CTEs são uma alternativa às subconsultas (também conhecidas como "subqueries"), que são 
				consultas aninhadas dentro de outras consultas SQL. As subconsultas podem ser difíceis de entender e manter, 
				especialmente quando elas precisam ser reutilizadas em várias partes do seu código. 
				As CTEs resolvem esse problema, permitindo que você defina uma consulta auxiliar em uma CTE e, em seguida, a use em outras partes da sua consulta principal².

				Data      : Segundo Semestre 2023
 */
 -- Na próxima linha a cláusula WITH permite criar uma CTE com o nome 'LinhasxTabela'
WITH LinhasxTabela AS (
SELECT
    schema_name(schema_id)	AS [Esquema proprietario],
    T.name					AS [Nome da Tabela],
    SUM(P.rows)				AS [Numero de linhas]
-- sys.tables e sys.partitions são views contidas no catálogo / dicionário de dados
FROM sys.tables		AS T
INNER JOIN 
     sys.partitions AS P ON T.object_id = P.object_id AND P.index_id in (0,1)
GROUP BY schema_name(schema_id), T.name
			 ) --Fim da CTE
SELECT [Esquema proprietario], [Nome da Tabela], [Numero de linhas]
FROM LinhasxTabela
UNION ALL
SELECT 'Total', '', SUM([Numero de linhas])
FROM LinhasxTabela