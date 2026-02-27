/* Centro Universitário FMU
-- CURSOS:
-- SUPERIOR DE TECNOLOGIA EM ANÁLISE E DESENVOLVIMENTO DE SISTEMAS
-- SUPERIOR DE TECNOLOGIA EM GESTÃO DA TECNOLOGIA DA INFORMAÇÃO
-- BACHARELADO EM SISTEMAS DE INFORMAÇÃO
-- BACHARELADO EM CIÊNCIAS DA COMPUTAÇÃO
-- DISCIPLINA:- Banco de Dados / Banco de Dados I
-- Scripts utilizados nas aulas de SQL: DDL e DML
-- Segundo Semestre 2020
--
-- CRIAÇÃO CONSULTAS (QUERIES) SIMPLES E JUNÇOES INTERNAS E EXTERNAS
*/
-- Exemplo de uma Query básica (Q.1):
--
/* Neste exemplo, como não existe qualquer restrição (Não declaramos a cláusula
   WHERE, o ra e nomealuno de todos os alunos serão exibidos.
*/
USE		FmuBancoDados
SELECT	ra, nomealuno
FROM	grp01.ALUNO;
--
-- Exemplo de uma Query básica (Q.2):
-
/* Neste exemplo, adicionamos a cláusula WHERE para estabelecer a condição de
   só exibir o ra e nomealuno para todos os alunos cujo código de curso é igual
   a 120.
*/
SELECT 	ra, nomealuno
FROM 	grp01.ALUNO
WHERE 	codcurso = 120
--
--Exemplo de uma Query básica (Q.3):
--
/* Neste exemplo ampliamos o número de colunas na cláusula SELECT
   e a query exibirá o ra, nome do aluno, o código do curso, idade e endereço de
   todos os alunos cujo código do curso for igual a 120
*/
SELECT 	ra, nomealuno, codcurso, idade, endereco
FROM 	grp01.ALUNO
WHERE 	codcurso = 120
--
--Exemplo de uma Query básica (Q.4):
--
/* Neste exemplo estamos exibindo os valores de todas as colunas da tabela ALUNO
   de todos os alunos cujo código de curso for igual a 120
   Recomenda-se não utilizar, no ambiente de produção, o asterisco "*" seguindo
   da clásula SELECT
   Explicaremos o motivo durante a aula   */   
SELECT 	*
FROM 	grp01.ALUNO
WHERE 	codcurso = 120
--
-- Exemplo de uma Query básica (Q.5):
--
/* Neste exemplo estamos exibindo os valores de todas as colunas da tabela ALUNO
   de todos os alunos cujo código de curso for igual a 120
   e na sequencia ordenaremos (Colacaremos em ordem crescente pelo nome do aluno)
   utilizando a clásula ORDER BY
   ORDER BY, por default, sempre ordenará crescentemente mas poderia utilizar:
   ORDER BY nome da coluna  ASC para ordenar em ordem crescente ou
   ORDER BY nome da coluna DESC para ordenar em ordem descrecente
*/
SELECT 	 *
FROM 	 grp01.ALUNO
WHERE 	 codcurso = 120
ORDER BY nomealuno DESC
--
--Exemplo de uma Query básica (Q.6):
--
/* Neste exemplo implementamos comentários para melhorar a Legibilidade da Query
   Para este objetivo utiliza-se hífem duplo "--" ou Slash duplo "//" ou então como
   nas linguagens C, Java e outras: [/*, /*] para abrir e fechar respectivamente um
   comentário
*/   
SELECT 	 ra, nomealuno, codcurso
FROM 	 grp01.ALUNO	-- Extraindo dados da tabela ALUNOS
WHERE 	 codcurso = 120 -- Curso Ciência da Computação
ORDER BY nomealuno 		-- Em ordem ascendente
/* A partir de agora vamos aumentar a complexidade de nossas queries utilizando
   o recurso de junções internas e externas
*/
--
--Exemplo de uma Query básica (Q.7a):
-- Aliases de Tabelas
--
/* Neste exemplo, além das junções, utilizaremos também o conceito de ALIAS de tabela
   ALIAS de tabela permite atribuir apelidos (mneumonicos) para as tabelas, o que
   facilita a construção de queries, tornando-as mais legíveis.
   Para atribuição do apelido, basta acrescentá-lo logo apos o nome da tabela, podendo
   opcionamente utilizar a cláusula "AS". Em  grp01.ALUNO A, A é o apelido da tabela
   ALUNO e em grp01.CURSO AS C, C é o apelido da tabela CURSO
   Definiremos a junção das tabelas ALUNO e CURSO na clásula WHERE
   */   
SELECT A.ra,  A.nomealuno, A.codcurso, C.nome-curso
FROM   grp01.ALUNO A, grp01.CURSO AS C   -- Aqui ocorre o produto cartesiano
WHERE (A.codcurso = C.codcurso)          -- Nesta linha e condição acontece
                                         -- a junção das tabelas ALUNO e CURSO
  AND (A.codcurso = 120)                 -- Nesta linha a outra condição é aplicada 
ORDER BY A.nomealuno                     -- Finalizando, o resultado é ordenado
--
--Exemplo de uma Query básica (Q.7b):
--Aliases de Tabelas
--
/* Neste exemplo definiremos a junção das tabelas ALUNO e CURSO na clásula FROM
   utilizando o operador de Junção (INNER JOIN)
   Operadores de junções foram introduzidos pelo SQL ANSI-92   
*/    
SELECT A.ra,  A.nomealuno, A.codcurso, C.nome-curso
FROM grp01.ALUNO A INNER JOIN grp01.CURSO  AS C -- A junção é Explicitada nesta linha
ON (A.codcurso = C.codcurso)                    -- A restrição para a junção
WHERE (A.codcurso = 120) 
ORDER BY A.nomealuno
--
--Exemplo de uma Query básica (Q.8a):
-- Aliases de Colunas
--
/* Neste exemplo vamos acrescentar técnicas de melhoria da legibilidade, utilizando
   ALIAS de coluna. Este recurso é muito útil quando queremos gerar rapidamente
   relatórios simples e elegantes.
   Assim como no ALIAS de tabela, podemos acrescentar um apelido para a coluna logo após
   um espaço seguido da coluna, ou então declarando a clásula (AS)
   Vejam os exemplos:  A.ra [codigo aluno], a coluna ra será exibida como "codigo do aluno"
   e A.nomealuno AS [nome-do-aluno], a coluna nomealuno será exibida como "nome-do-aluno"   
*/
SELECT 	 A.ra 		 AS	[codigo aluno]
		,A.nomealuno AS [nome-do-aluno]
		,A.codcurso  AS [codigo-do-curso]
		,C.nomecurso AS [nome-do-curso]
FROM 	grp01.ALUNO A, grp01.CURSO C
WHERE 	(A.codcurso = C.codcurso) AND (A.codcurso = 120) 
ORDER BY A.nomealuno
--
--Exemplo de uma Query básica (Q.8b):
-- Aliases de Colunas
--
SELECT	 A.ra 		 AS	[codigo aluno]
		,A.nomealuno AS [nome-do-aluno]
		,A.codcurso  AS [codigo-do-curso]
		,C.nomecurso AS [nome-do-curso]
FROM grp01.ALUNO A 
INNER JOIN grp01.CURSO C            -- A junção é Explicitada nesta linha
ON    (A.codcurso = C.codcurso)     -- A condição para ocorrência da junção
WHERE (A.codcurso = 120) 
ORDER BY A.nomealuno
--
--Exemplo de uma Query básica (Q.8c):
-- Aliases de Colunas
--
SELECT A.ra 		[codigo-aluno]
      ,A.nomealuno	[nome-do-aluno]
	  ,A.codcurso 	[codigo-do-curso]
	  ,C.nome-curso [nome-do-curso]
FROM grp01.ALUNO   A, grp01.CURSO C
WHERE (A.codcurso = C.codcurso) AND 
      (A.codcurso = 121) 
ORDER BY A.nomealuno
--
--Exemplo de uma Query básica (Q.8d):
-- Aliases de Colunas
--
SELECT A.ra    		[codigo-aluno]
	  ,A.nomealuno	[nome-do-aluno]
	  ,A.codcurso   [codigo-do-curso]
	  ,C.nome-curso [nome-do-curso]
FROM  grp01.ALUNO A
INNER JOIN grp01.CURSO C
ON (A.codcurso = C.codcurso) 
WHERE (A.codcurso = 121) 
ORDER BY A.nomealuno
--
--
--
/* Nas próximas queries utilizaremos alguns operadores de comparação em especial
   os operadores LIKE, BETWEEN e operadores de conjunto como IN, NOT IN
*/
--Exemplo de uma Query básica (Q.9a):
-- OPERADOR LIKE
--
/* Neste exemplo além da junção [IMPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   alunos cujo nome se inicia com as letras 'jo'
   Utilizaremos também o operador LIKE, introduzido no padrão SQL92, é um poderoso 
   artifício para comparação de textos em bancos de dados relacionais
*/
SELECT A.ra 		[codigo-aluno]
	  ,A.nomealuno 	[nome-do-aluno]
	  ,A.codcurso 	[codigo-do-curso]
	  ,C.nome-curso [nome-do-curso]
FROM grp01.ALUNO  A, grp01.CURSO  C 
WHERE (A.codcurso = C.codcurso) AND 
       A.nomealuno LIKE ‘Jo%’ 
--
--Exemplo de uma Query básica (Q.9b):
-- OPERADOR LIKE
--
/* Neste exemplo além da junção [EXPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   alunos cujo nome se inicia com as letras 'jo'
   Utilizaremos também o operador LIKE, introduzido no padrão SQL92, é um poderoso 
   artifício para comparação de textos em bancos de dados relacionais
   Utilizaremos também o caractere curinga percentagem "%"
*/
SELECT A.ra 		[codigo-aluno]
	  ,A.nomealuno 	[nome-do-aluno]
	  ,A.codcurso 	[codigo-do-curso]
	  ,C.nome-curso [nome-do-curso]
FROM ALUNO A JOIN CURSO  C            --Veja que estamos utilizando apenas JOIN
                                      --e não (INNER JOIN)
ON (A.codcurso = C.codcurso) 
WHERE A.nomealuno LIKE ‘Jo%’ 
--
--Exemplo de uma Query básica (Q.10a):
-- OPERADOR LIKE
--
/* Neste exemplo além da junção [EXPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   alunos cujo nome se inicia com as letras 'jo'
   Utilizaremos também o operador LIKE, introduzido no padrão SQL92, é um poderoso 
   artifício para comparação de textos em bancos de dados relacionais
   Utilizaremos também o caractere curinga sublinha "_"
*/
SELECT A.ra 	[codigo-aluno]
,A.nomealuno 	[nome-do-aluno]
,A.codcurso 	[codigo-do-curso]
,C.nomecurso 	[nome-do-curso]
,FORMAT(C.reconhecimento,’dd-MM-yyyy’) [Data-Reconhecimento]
FROM  grp01.ALUNO A 
JOIN  grp01.CURSO C 
ON (A.codcurso = C.codcurso)
WHERE C.reconhecimento LIKE ‘________1_’ 
--
--Exemplo de uma Query básica (Q.10b):
-- OPERADOR LIKE
--
/* Neste exemplo além da junção [IMPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   alunos cujo nome se inicia com as letras 'jo'
   Utilizaremos também o operador LIKE, introduzido no padrão SQL92, é um poderoso 
   artifício para comparação de textos em bancos de dados relacionais
   Utilizaremos também o caractere curinga sublinha "_"
*/
SELECT A.ra 	[codigo-aluno]
,A.nomealuno 	[nome-do-aluno]
,A.codcurso 	[codigo-do-curso]
,C.nomecurso 	[nome-do-curso]
,FORMAT(C.reconhecimento,’dd-MM-yyyy’) [Data-Reconhecimento]
FROM grp01.ALUNO A, grp01.CURSO C 
WHERE (A.codcurso = C.codcurso) AND 
C.reconhecimento LIKE ‘________1_’ 
--
--Exemplo de uma Query básica (Q.11a):
--Operações com conjuntos
--
/* Neste exemplo além da junção [IMPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   Utilizaremos o operador UNION da teoria do conjuntos para gerar um RELAÇÃO resultante
   de duas outras consultas.
*/
SELECT A.ra [codigo-aluno]
	  ,A.nomealuno [nome-do-aluno]
      ,A.codcurso  [codigo-do-curso]
      ,C.nomecurso [nome-do-curso]
FROM grp01.ALUNO A, grp01.CURSO C 
WHERE (A.codcurso = C.codcurso) AND (A.codcurso = 120) 
UNION
SELECT A.ra [codigo-aluno]
      ,A.nomealuno [nome-do-aluno]
      ,A.codcurso  [codigo-do-curso]
      ,C.nomecurso [nome-do-curso]
FROM grp01.ALUNO A, grp01.CURSO C 
WHERE (A.codcurso = C.codcurso) AND (A.codcurso = 121) 
--
-- Exemplo de uma Query básica (Q.11b):
-- Operações com conjuntos
--
/* Neste exemplo além da junção [EXPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   Utilizaremos o operador UNION da teoria do conjuntos para gerar um RELAÇÃO resultante
   de duas outras consultas.
*/
SELECT A.ra 	   [codigo-aluno]
	  ,A.nomealuno [nome-do-aluno]
	  ,A.codcurso  [codigo-do-curso]
	  ,C.nomecurso [nome-do-curso]
FROM grp01.ALUNO A 
INNER JOIN grp01.CURSO C 
ON (A.codcurso = C.codcurso)
WHERE (A.codcurso = 120) 
UNION
SELECT A.ra 	   [codigo-aluno]
	  ,A.nomealuno [nome-do-aluno]
	  ,A.codcurso  [codigo-do-curso]
	  ,C.nomecurso [nome-do-curso]
FROM grp01.ALUNO A 
INNER JOIN grp01.CURSO C 
ON (A.codcurso = C.codcurso)
WHERE (A.codcurso = 121) 
--
--Exemplo de uma Query básica (Q.12):
-- Operações com conjuntos
--
/* Neste exemplo além da junção [IMPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   Utilizaremos o operador IN da teoria do conjuntos para gerar um nova RELAÇÃO
*/
SELECT A.ra         [codigo-aluno]
	  ,A.nomealuno  [nome-do-aluno]
      ,A.codcurso   [codigo-do-curso]
      ,C.nome-curso [nome-do-curso]
FROM grp01.ALUNOS A, grp01.CURSO C
WHERE (A.codcurso = C.codcurso) AND 
      (A.codcurso IN (120, 125)) 
--
--Exemplo de uma Query básica (Q.13):
-- Operações com conjuntos
--
/* Neste exemplo além da junção [IMPLICITA] das tabelas ALUNO e CURSO a query exibira apenas os
   Utilizaremos o operador NOT IN da teoria do conjuntos para gerar um nova RELAÇÃO
*/
SELECT A.ra         [codigo-aluno]
	  ,A.nomealuno  [nome-do-aluno]
      ,A.codcurso   [codigo-do-curso]
      ,C.nome-curso [nome-do-curso]
FROM grp01.ALUNOS A, grp01.CURSO C
WHERE (A.codcurso = C.codcurso) AND 
      (A.codcurso NOT IN (120, 125))
--
--
--	  
/* Nas próximas queries exploraremos o conceito de FUNÇÕES DE AGREGAÇÃO
   Funções de Agregação, normalmente, são funções estatísticas, cujo parâmetro
   pode ser uma ou mais colunas ou uma expressão matemática envolvendo colunas.
   Funções de agreção retornam um e somente um valor.
*/
--
--Exemplo de uma Query básica (Q.14):
--FUNÇÕES DE AGREGAÇÃO
--
/* Neste exemplo calculamos a média de idade dos alunos.
   Utilizamos uma composição de funções AVG(DATEDIFF()), onde AVG é uma função 
   do padrão ISO/IEC e DATEDIFF é um função proprietária do MS TransacSQL
*/
SELECT AVG(DATEDIFF(year,A.datanasc, '2020-10-26'))
FROM grp01.ALUNO AS A
--
--Exemplo de uma Query básica (Q.15):
--FUNÇÕES DE AGREGAÇÃO
--
/* Neste exemplo utilizamos as FUNÇÕES DE AGREGAÇÃO MIN, AVG e MAX juntamente
   com o OPERADOR BETWEEN.
   A query retornará a menor nota, a nota media e a maior nota para os alunos
   cujos códigos das disciplinas estão entre 500 e 600
*/
SELECT  MIN( B.notaavcont), AVG(B.notaavcont), MAX(B.notaavcont)
FROM 	grp01.BOLETIM AS B
WHERE 	B.coddisciplina BETWEEN 500 AND 600
--
--Exemplo de uma Query básica (Q.16):
-- FUNÇÕES DE AGREGAÇÃO
--
/* Neste exemplo utilizamos a FUNÇÃO DE AGREGAÇÃO [COUNT]
   Esta função conta todas as ocorrências de ra's, inclusive as repetições 
*/
SELECT  COUNT (B.ra) 
FROM 	grp01.BOLETIM AS B
--
--Exemplo de uma Query básica (Q.17):
-- FUNÇÕES DE AGREGAÇÃO
--
/* Neste exemplo utilizamos a FUNÇÃO DE AGREGAÇÃO [COUNT] com o parâmetro DISTINCT
   Esta função conta todas as ocorrências de ra's, excluindo as repetições 
*/
SELECT  COUNT (DISTINCT B.ra) 
FROM 	grp01.BOLETIM AS B
/* Nas próximas queries utilizaremos parte do arsenal de comandos do SQL padrão 
   ISO/IEC, combinando Junções implicitas e explicitas, operadores da teoria
   dos conjuntos, juntamente com funções de agregação
   Introduziremos o conceito de subqueries, também chamadas de queries aninhadas 
*/
--
--Exemplo de uma Query básica (Q.18):
-- SubQueries / Queries aninhadas
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja Nota da 
   Avaliação Continuada for maior ou igual a média dos alunos do curso cujo código
   for igual a 120
   Note que estamos aplicando uma Junção IMPLICITA envolvendo três tabela.
*/
SELECT A.ra,  A.nomealuno
      ,D.nomedisciplina
      ,B.notaavcont
FROM grp01.ALUNO  A, grp01. BOLETIM  B, grp01. DISCIPLINA D 
WHERE (A.ra = B.ra) AND (B.coddisciplina =  D.coddisciplina) -- Junção IMPLICITA
                    AND  B.notaavcont >=                     -- Condição geral 
/* Neste trecho do script temos a subquerie que calculará a média da Avaliação
   continuada dos alunos que fazem parte do curso cujo código é 120
*/   
					    (                                    -- Inicio da subquery
						 SELECT AVG(B.notaavcont) 
						 FROM grp01.BOLETIM B, grp01.ALUNO A
						 WHERE (A.ra = B.ra) AND (A.codcurso=120) 
                        );                                   -- Final da Subquery  
--
--Exemplo de uma Query básica (Q.18a):
-- SubQueries / Queries aninhadas
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja Nota da 
   Avaliação Continuada for maior ou igual a média dos alunos do curso cujo código
   for igual a 120
   Note que estamos aplicando uma Junção EXPLICITA envolvendo três tabela.
*/
SELECT A.ra,  A.nomealuno
      ,D.nomedisciplina
      ,B.notaavcont
FROM grp01.ALUNO A 
     INNER JOIN                            -- inicio da junção EXPLICITA 
     grp01.BOLETIM B ON (A.ra = B.ra)
	 INNER JOIN 
	 grp01.DISCIPLINA D ON (B.coddisciplina =  D.coddisciplina)
WHERE B.notaavcont >=                     --Condição geral 
/* Neste trecho do script temos a subquerie que calculará a média da Avaliação
   continuada dos alunos que fazem parte do curso cujo código é 120
*/   
					  (                                    -- Inicio da subquery
						SELECT AVG(B.notaavcont) 
						FROM grp01.BOLETIM B, grp01.ALUNO A
						WHERE (A.ra = B.ra) AND (A.codcurso=120) 
                      );                                   -- Final da Subquery  
--
--Exemplo de uma Query básica (Q.19):
-- SubQueries / Queries aninhadas
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja [média final]
   for maior ou igual a [média final] dos alunos do curso cujo código
   for igual a 120
   Note que estamos aplicando uma Junção IMPLICITA envolvendo três tabela.
   Perceba que estamos utilizando expressões matematicas fora e dentro da subquery
*/
SELECT A.ra
      ,A.nomealuno
      ,D.nomedisciplina
      ,B.notaavcont
FROM grp01.ALUNO A, grp01.BOLETIM B, grp01.DISCIPLINA D 
WHERE (A.ra = B.ra) AND 
      (B.coddisciplina=D.coddisciplina) AND 
	  (0.3*B.notaavcont + 0.7*B.notaprvreg)>= 
	                            (
							      SELECT AVG(0.3*B.notaavcont + 0.7*B.notaprvreg) 
							      FROM grp01.BOLETIM B, grp01.ALUNO A
							      WHERE (A.ra = B.ra)AND (A.codcurso=120) 
                                );
--
--Exemplo de uma Query básica (Q.19a):
-- SubQueries / Queries aninhadas
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja [média final]
   for maior ou igual a [média final] dos alunos do curso cujo código
   for igual a 120
   Note que estamos aplicando uma Junção EXPLICITA envolvendo três tabela.
   Perceba que estamos utilizando expressões matematicas fora e dentro da subquery
*/
SELECT A.ra
      ,A.nomealuno
      ,D.nomedisciplina
      ,B.notaavcont
FROM grp01.ALUNO A
INNER JOIN
grp01.BOLETIM B ON (A.ra = B.ra)
INNER JOIN 
grp01.DISCIPLINA D ON (B.coddisciplina=D.coddisciplina)
WHERE(0.3*B.notaavcont + 0.7*B.notaprvreg)>= 
	                            (
							      SELECT AVG(0.3*B.notaavcont + 0.7*B.notaprvreg) 
							      FROM grp01.BOLETIM B, grp01.ALUNO A
							      WHERE (A.ra = B.ra)AND (A.codcurso=120) 
                                );
--
--Exemplo de uma Query básica (Q.20):
-- SubQueries / Queries aninhadas
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja 
   [Nota da Avaliação Continuada] for igual a [Maior Nota da Avaliação Continuada]
   dos alunos do curso cujo código for igual a 120
   Note que estamos aplicando uma Junção IMPLICITA envolvendo três tabela.
*/
SELECT A.ra
      ,A.nomealuno
      ,D.nomedisciplina
      ,B. notaavcont
FROM grp01.ALUNO A, grp01.BOLETIM B, grp01.DISCIPLINA D 
WHERE (A.ra = B.ra) AND (B.coddisciplina =  D.coddisciplina) AND 
       B.notaavcont = 
					(
						SELECT MAX(B.notaavcont) 
						FROM grp01.BOLETIM B, grp01.ALUNO A 
						WHERE (A.ra = B.ra) AND (A.codcurso=125) 
					);
--
--Exemplo de uma Query básica (Q.20a):
-- SubQueries / Queries aninhadas
--

/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja 
   [Nota da Avaliação Continuada] for igual a [Maior Nota da Avaliação Continuada]
   dos alunos do curso cujo código for igual a 120
   Note que estamos aplicando uma Junção EXPLICITA envolvendo três tabela.
*/
SELECT A.ra
      ,A.nomealuno
      ,D.nomedisciplina
      ,B. notaavcont
FROM grp01.ALUNO A INNER JOIN grp01.BOLETIM B
				   ON (A.ra = B.ra)  	
                   INNER JOIN grp01.DISCIPLINA D
				   ON (B.coddisciplina =  D.coddisciplina)
WHERE B.notaavcont = 
					(
						SELECT MAX(B.notaavcont) 
						FROM grp01.BOLETIM B, grp01.ALUNO A 
						WHERE (A.ra = B.ra) AND (A.codcurso=125) 
					);
--
--Exemplo de uma Query básica (Q.21):
--SubQueries / Queries aninhadas / Operador Teoria dos Conjuntos
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO e que NÃO estão matriculados, isto é, NÃO estão inclusos na tabela
   MATRICULA.   
   Note que estamos utilizando o conceito de subquery para selecionar todos os
   alunos matriculados.
*/
SELECT A.ra,  A.nomealuno 
FROM   grp01.ALUNO A
WHERE  A.ra NOT IN   -- Operador da teoria dos conjuntos (NOT IN - NÃO ESTÁ CONTIDO)
					(                             -- Inicio da subquery
						SELECT M.ra 
						FROM   grp01.MATRICULA M
					)                             -- Final da subquery
--
--Exemplo de uma Query básica (Q.22):
--SubQueries / Queries aninhadas / Operador BETWEEN
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja 
   [Nota da Avaliação Continuada] estiver no intervalo [2.5;5.0] e para tanto
   estamos utilizando o operador BETWEEN. A mesma restrição poderia ter sido
   escrita utilizando (B. notaavcont >= 2.5 AND B. notaavcont <=5.0)
   Note que estamos aplicando uma Junção IMPLICITA envolvendo três tabela.
*/
SELECT A.ra
      ,A.nomealuno
      ,D.nomedisciplina
      ,B.notaavcont
FROM grp01.ALUNO A, grp01.BOLETIM  B, grp01.DISCIPLINA D 
WHERE (A.ra = B.ra) AND (B.coddisciplina =  D.coddisciplina) 
                    AND (B. notaavcont BETWEEN 2.5 AND 5.0)
--
--Exemplo de uma Query básica (Q.22a):
--SubQueries / Queries aninhadas / Operador BETWEEN
--
/* Neste exemplo exibiremos um conjunto de informações dos alunos, extraidas das 
   tabelas ALUNO, BOLETIM e DISCIPLINA, apenas para os alunos cuja 
   [Nota da Avaliação Continuada] estiver no intervalo [2.5;5.0] e para tanto
   estamos utilizando o operador BETWEEN. A mesma restrição poderia ter sido
   escrita utilizando (B. notaavcont >= 2.5 AND B. notaavcont <=5.0)
   Note que estamos aplicando uma Junção IMPLICITA envolvendo três tabela.
*/
SELECT A.ra
      ,A.nomealuno
      ,D.nomedisciplina
      ,B.notaavcont
FROM grp01.ALUNO A, grp01.BOLETIM  B, grp01.DISCIPLINA D 
WHERE (A.ra = B.ra) AND (B.coddisciplina =  D.coddisciplina) 
                    AND (B. notaavcont BETWEEN 2.5 AND 5.0)
--
--Exemplo de uma Query básica (Q.23):
--FUNÇÕES DE AGREGAÇÃO COM GROUP BY
--
/* Nas próximas queries utilizaremos as FUNÇÕES DE AGREGAÇÃO COM GROUP BY
   Neste exemplo faremos uma JUNÇÃO IMPLICITA para gerar o resultado esperado
   Na sequência agruparemos (GROUP BY) o resultado da query pelas colunas nomecurso,
   nomealuno e nomedisciplina   
*/
SELECT 	 A.nomealuno
		,C.nomecurso
		,D.nomedisciplina 
FROM   	grp01.ALUNO AS A, grp01. CURSO AS C,	grp01.DISCIPLINA AS D
WHERE 	(A.codcurso = C.codcurso) AND (A.codcurso = D.codcurso)
GROUP BY C.nomecurso, A.nomealuno, D.nomedisciplina
--
--Exemplo de uma Query básica (Q.23a):
--FUNÇÕES DE AGREGAÇÃO COM GROUP BY
--
/* Nas próximas queries utilizaremos as FUNÇÕES DE AGREGAÇÃO COM GROUP BY
   Neste exemplo faremos uma JUNÇÃO EXPLICITA para gerar o resultado esperado
   Na sequência agruparemos (GROUP BY) o resultado da query pelas colunas nomecurso,
   nomealuno e nomedisciplina   
*/
SELECT 	 A.nomealuno
		,C.nomecurso
		,D.nomedisciplina 
FROM   	grp01.ALUNO AS A
		INNER JOIN
		grp01. CURSO AS C
		ON (A.codcurso = C.codcurso)
		INNER JOIN 
		grp01.DISCIPLINA AS D
		ON (A.codcurso = D.codcurso)
GROUP BY C.nomecurso, A.nomealuno, D.nomedisciplina
--
--Exemplo de uma Query básica (Q.23c):
--FUNÇÕES DE AGREGAÇÃO COM GROUP BY
--
/* Nas próximas queries utilizaremos as FUNÇÕES DE AGREGAÇÃO COM GROUP BY
   Neste exemplo faremos uma JUNÇÃO EXPLICITA envolvendo as tabelas
   ALUNO, BOLETIM, CURSO e DISCIPLINA
   Vamos exibir a disciplina, a Menor Média, Média das Médias e a Maior média.
   Agrupudas (GROUP BY) o resultado da query pela coluna nomedisciplina   
*/
SELECT 	 D.nomedisciplina
        ,MIN(0.30*B.notaavcont+0.70*notaprvreg) [Menor Média]
		,AVG(0.30*B.notaavcont+0.70*notaprvreg) [Média] 
		,MAX(0.30*B.notaavcont+0.70*notaprvreg) [Maior Média]
FROM   	grp01.ALUNO AS A
		INNER JOIN
		grp01.BOLETIM B
		ON (A.ra = B.ra)
		INNER JOIN
		grp01.CURSO AS C
		ON (A.codcurso = C.codcurso)
		INNER JOIN 
		grp01.DISCIPLINA AS D
		ON (A.codcurso = D.codcurso)
GROUP BY D.nomedisciplina
--
--Exemplo de uma Query básica (Q.23d):
--FUNÇÕES DE AGREGAÇÃO COM GROUP BY
--
/* Nas próximas queries utilizaremos as FUNÇÕES DE AGREGAÇÃO COM GROUP BY
   Neste exemplo faremos uma JUNÇÃO EXPLICITA envolvendo as tabelas
   ALUNO, BOLETIM, CURSO e DISCIPLINA
   Vamos exibir a disciplina, a Menor Média, Média das Médias e a Maior média.
   Agrupudas (GROUP BY) o resultado da query pela coluna nomecurso   
*/
SELECT 	 C.nomecurso
        ,MIN(0.30*B.notaavcont+0.70*notaprvreg) [Menor Média]
		,AVG(0.30*B.notaavcont+0.70*notaprvreg) [Média] 
		,MAX(0.30*B.notaavcont+0.70*notaprvreg) [Maior Média]
FROM   	grp01.ALUNO AS A
		INNER JOIN
		grp01.BOLETIM B
		ON (A.ra = B.ra)
		INNER JOIN
		grp01.CURSO AS C
		ON (A.codcurso = C.codcurso)
		INNER JOIN 
		grp01.DISCIPLINA AS D
		ON (A.codcurso = D.codcurso)
GROUP BY C.nomecurso
--
--Exemplo de uma Query básica (Q.23d):
--FUNÇÕES DE AGREGAÇÃO COM GROUP BY
--
/* Nas próximas queries utilizaremos as FUNÇÕES DE AGREGAÇÃO COM GROUP BY
   Neste exemplo faremos uma JUNÇÃO EXPLICITA envolvendo as tabelas
   ALUNO, BOLETIM, CURSO e DISCIPLINA
   Vamos exibir a disciplina, a Menor Média, Média das Médias e a Maior média
   E Agrupando (GROUP BY) o resultado da query pelas colunas coddisciplina e
   nomedisciplina e definindo com a cláusula HAVING as restrições de agrupamento   
*/
SELECT 	 	 D.coddisciplina                        [Código da Disciplina]
			,D.nomedisciplina						[Nome da Disciplina]
			,MIN(0.30*B.notaavcont+0.70*notaprvreg) [Menor Média]
			,AVG(0.30*B.notaavcont+0.70*notaprvreg) [Média] 
			,MAX(0.30*B.notaavcont+0.70*notaprvreg) [Maior Média]
FROM   		grp01.ALUNO AS A
			INNER JOIN
			grp01.BOLETIM B
			ON (A.ra = B.ra)
			INNER JOIN
			grp01.CURSO AS C
			ON (A.codcurso = C.codcurso)
			INNER JOIN 
			grp01.DISCIPLINA AS D
			ON (A.codcurso = D.codcurso)
GROUP BY 	D.nomedisciplina, D.coddisciplina
HAVING 		D.coddisciplina BETWEEN 500 AND 600
ORDER BY 	D.coddisciplina
--
--Exemplo de uma Query básica (Q.24):
--FUNÇÕES DE AGREGAÇÃO COM GROUP BY, HAVING and GROUP BY
--
/* Nesta query utilizaremos as FUNÇÕES DE AGREGAÇÃO COM GROUP BY, HAVING
   e GROUP BY
   Faremos uma JUNÇÃO IMPLICITA envolvendo as tabelas ALUNO, BOLETIM, CURSO e
   DISCIPLINA
*/
SELECT 	 	 A.ra					[Registro do Aluno]
			,A.nomealuno			[Nome do Aluno]
			,C.nomecurso			[Nome do Curso]
			,D.nomedisciplina 		[Nome da Disciplina]
FROM 		grp01.ALUNO AS A, grp01.CURSO AS  C, grp01.DISCIPLINA AS D
WHERE 		(A.codcurso = C.codcurso) AND 
            (A.codcurso = D.codcurso)
GROUP BY 	C.nomecurso, A.codcurso, A.nomealuno, A.ra, D.nomedisciplina
HAVING 		A.codcurso BETWEEN 120 AND 121
--
--Exemplo de uma Query básica (Q.24a):
--FUNÇÕES DE AGREGAÇÃO COM GROUP BY, HAVING and GROUP BY
--
/* Nesta query utilizaremos as FUNÇÕES DE AGREGAÇÃO COM GROUP BY, HAVING
   e GROUP BY
   Faremos uma JUNÇÃO IMPLICITA envolvendo as tabelas ALUNO, BOLETIM, CURSO e
   DISCIPLINA
*/
SELECT 	 	 A.ra					[Registro do Aluno]
			,A.nomealuno			[Nome do Aluno]
			,C.nomecurso			[Nome do Curso]
			,D.nomedisciplina		[Nome da Disciplina] 
FROM 		grp01.ALUNO AS A
			INNER JOIN
			grp01.CURSO AS  C
			ON (A.codcurso = C.codcurso)
			INNER JOIN
			grp01.DISCIPLINA AS D
			ON (A.codcurso = D.codcurso)
GROUP BY 	C.nomecurso, A.codcurso, A.nomealuno, A.ra, D.nomedisciplina
HAVING 		A.codcurso BETWEEN 120 AND 121
--
--Exemplo de uma Query básica (Q.25):
--FUNÇÕES DE AGRUPAMENTO
--
SELECT		 A.ra					[Registro do Aluno]
			,A.nomealuno			[Nome do Aluno]
			,C.nomecurso			[Nome do Curso]
			,D.nomedisciplina		[Nome da Disciplina] 
FROM 		grp01.ALUNO AS A, grp01. CURSO AS C, grp01. DISCIPLINA AS D
WHERE 		(A.codcurso = C.codcurso) AND 
			(A.codcurso = D.codcurso)
GROUP BY 	C.nomecurso, A.nomealuno, A.ra, D.nomedisciplina
ORDER BY 	C.nomecurso, A.nomealuno
--
--Exemplo de uma Query básica (Q.25a):
--FUNÇÕES DE AGRUPAMENTO
--
SELECT		 A.ra					[Registro do Aluno]
			,A.nomealuno			[Nome do Aluno]
			,C.nomecurso			[Nome do Curso]
			,D.nomedisciplina		[Nome da Disciplina] 
FROM 		grp01.ALUNO AS A
			INNER JOIN
			grp01. CURSO AS C
			ON (A.codcurso = C.codcurso
			INNER JOIN
			grp01. DISCIPLINA AS D
			ON (A.codcurso = D.codcurso)
GROUP BY 	C.nomecurso, A.nomealuno, A.ra, D.nomedisciplina
ORDER BY 	C.nomecurso, A.nomealuno
--
-- JUNÇÕES EXTERNAS: LEFT JOIN, RIGHT JOIN e FULL JOIN
--
/* Junções externas são outro grupo de declarações SQL para extração de dados
   de mais de uma TABELA.
   Este tipo de junção retornam dados, com e sem correspondências, das tabelas
   envolvidas nas consultas.
   Um comparação muito simples é considerar que as junções internas utilizar o 
   operador lógico AND enquanto que as junções externas utilizam o operador 
   lógiCO OR.
/*
-- Objetivo		: Exemplificar aplicação de junção externa (OUTER JOIN) considerando
--              : duas Tabelas
*/
SELECT 	 A.ra 			[Registro do Aluno]
		,A.nomealuno 	[Nome do Aluno]
		,C.nomecurso    [Nome do Curso]
FROM grp01.ALUNO A 
	 LEFT OUTER JOIN 
	 grp01.CURSO C 
	 ON A.codcurso = C.codcurso
WHERE (C.nomecurso) LIKE 'CST%'
ORDER BY A.nomealuno
--
-- Objetivo		: Exemplificar o uso de GROUP BY / HAVING e ORDER BY (ASC e DESC)
--
--				: Exemplificar a aplicação de Junções externas 
/* 				Left Outer Join (Junção externa à esquerda).   O resultado desta seleção sempre contém todos os registros da tabela esquerda 
				(isto é, a primeira tabela mencionada na consulta), mesmo quando não exista registros correspondentes na tabela direita. 
				Desta forma, esta seleção retorna todos os valores da tabela esquerda com os valores da tabela direita correspondente, ou 
				quando não há correspondência retorna um valor NULL. */
--
SELECT 		 A.ra 									[Registro do Aluno]
			,A.nomealuno 							[Nome do Aluno]
			,D.nomedisciplina 						[Nome Disciplina] 
			,B.notaavcont 							[Nota Av. Continuada]
			,B.notaprvreg 							[Nota Prov Regimental]
			,(B.notaprvreg*0.70+B.notaavcont*0.30)  [Média do aluno]
FROM 		grp01.ALUNO A 
			LEFT OUTER JOIN 
			grp01.BOLETIM B 
			ON A.ra=B.ra
			LEFT OUTER JOIN 
			grp01.DISCIPLINA D 
			ON B.coddisciplina = D.coddisciplina
WHERE 		(B.notaprvreg*0.70+B.notaavcont*0.30) > 1
ORDER BY A.nomealuno
/*
-- Objetivo		: Exemplificar o uso da jUNÇÃO EXTERNA: RIGHT JOIN, juntamente com
                  GROUP BY / HAVING e ORDER BY (ASC e DESC)
*/
SELECT		 A.ra [Registro do Aluno]
			,A.nomealuno [Nome do Aluno]
			,C.nomecurso [Nome do Curso] 
FROM 		grp01.ALUNO A 
			RIGHT OUTER JOIN 
			grp01.CURSO C 
			ON A.codcurso = C.codcurso
WHERE 		(C.nomecurso) like 'CST%'
ORDER BY 	A.nomealuno
--
--
/* 
           Right Outer Join (Junção externa à direita).Esta operação é inversa 
		   à anterior e retorna sempre todos os registros da tabela à direita 
		   (a segunda tabela mencionada na consulta), mesmo se não existir registro
		   correspondente na tabela à esquerda. Nestes casos, o valor NULL é 
		   retornado quando não há correspondência.
*/
--
SELECT 		 A.ra 									[Registro do Aluno]
			,A.nomealuno 							[Nome do Aluno]
			,D.nomedisciplina 						[Nome Disciplina] 
			,B.notaavcont 							[Nota Av. Continuada]
			,B.notaprvreg 							[Nota Prov Regimental]
			,(B.notaprvreg*0.70+B.notaavcont*0.30)  [Média do aluno]
FROM 		grp01.ALUNO A RIGHT OUTER JOIN 
			grp01.BOLETIM B 
			ON A.ra = B.ra
			RIGHT OUTER JOIN 
			grp01.DISCIPLINA D 
			ON B.coddisciplina = D.coddisciplina
WHERE 		(B.notaprvreg*0.70+B.notaavcont*0.30) > 1
ORDER BY 	A.nomealuno
--
/*
			Full Outer Join (Junção externa total). Esta operação apresenta todos 
			os dados das tabelas à esquerda e à direita, mesmo que não possuam 
			correspondência em outra tabela. A tabela combinada possuirá assim 
			todos os registros de ambas as tabelas e apresentará valores nulos para
			os registros sem correspondência.
*/
SELECT 		 A.ra 			[Registro do Aluno]
			,A.nomealuno 	[Nome do Aluno]
			,C.nomecurso 	[Nome do Curso]
FROM   		grp01.ALUNO A 
			FULL OUTER JOIN 
			grp01.CURSO C 
			ON A.codcurso = C.codcurso
WHERE 		(C.nomecurso) LIKE 'CST%'
ORDER BY 	A.nomealuno
--
--
SELECT 		 A.ra [Registro do Aluno]
			,A.nomealuno [Nome do Aluno]
			,D.nomedisciplina [Nome Disciplina] 
			,B.notaavcont [Nota Av. Continuada]
			,B.notaprvreg [Nota Prov Regimental]
			,(B.notaprvreg*0.70+B.notaavcont*0.30) [Média do aluno]
FROM 		grp01.ALUNO A 
			FULL OUTER JOIN 
			grp01.BOLETIM B 
			ON A.ra = B.ra
			FULL OUTER JOIN 
			grp01.DISCIPLINA D 
			ON B.coddisciplina = D.coddisciplina
WHERE 		(B.notaprvreg*0.70+B.notaavcont*0.30)>1
ORDER BY 	A.nomealuno
--
--
--
/* Neste exemplo, utilizando a JUNÇÃO EXTERNA: LEFT JOIN exibiremos todos os alunos
   que não estão matriculados em nenhuma DISCIPLINA.
   Perceba que na coluna mais a esquerda será exibido NULL
*/   
SELECT 		 A.ra
			,A.nomealuno
			,D.nomedisciplina
			,B.semestre
FROM 		grp01.DISCIPLINA D 
			LEFT JOIN
			grp01.BOLETIM B 
			ON B.coddisciplina = D.coddisciplina
			LEFT JOIN 
			grp01.ALUNO A 
			ON A.ra = B.ra
--
--
--
/* Neste exemplo, utilizando a JUNÇÃO EXTERNA: LEFT JOIN exibiremos todos os alunos
   que não estão matriculados em nenhum SEMESTRE LETIVO.
   Perceba que na coluna mais a esquerda será exibido NULL
*/  
SELECT 		 A.ra
			,A.nomealuno
			,M.turma
FROM 		grp01.ALUNO A 
			LEFT JOIN
			grp01.MATRICULA M 
			ON A.ra=M.ra
--
--
--
/* Neste exemplo, utilizando a JUNÇÃO EXTERNA: RIGHT JOIN exibiremos todos os alunos
   que não estão matriculados em nenhum SEMESTRE LETIVO.
   Perceba que na coluna mais a esquerda será exibido NULL
*/
SELECT 		 A.ra
			,A.nomealuno
			,M.turma
FROM 		grp01.ALUNO A 
			RIGHT JOIN
			grp01.MATRICULA M 
			ON A.ra=M.ra 			