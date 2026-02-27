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
    Objetivo  : Exibir todas as tabelas e respectivas linhas de um BANCO DE DADOS
	            Estas informações são extraidas das Views do Catálogo de dados
    Data      : Segundo Semestre 2023

    CRIAÇÃO DO DATABASE SE ELE NÃO EXISTIR
*/
-- Definição de variáveis globais.
-- Definição do path
:setvar SqlSamplesSourceDataPath "C:\BDFmuQuiManha\"
-- Definição do banco de dados que deseja-se exibir as tabelas e linhas
:setvar DatabaseName "BDFmuQuiManha"
-- Definição do schema
:setvar SchemaName   "tQuiManha"
-- Definição da linguagem 
:setvar LangDefault  "us_english"
SELECT
    schema_name(schema_id) 	AS [Esquema proprietario],
    T.name 					AS [Nome da Tabela],
    SUM(P.rows) 			AS [Numero de linhas]
FROM sys.tables AS T
INNER JOIN 
     sys.partitions AS P 
	 ON T.object_id = P.object_id 
	 AND 
	    P.index_id in (0,1)
GROUP BY schema_name(schema_id), T.name