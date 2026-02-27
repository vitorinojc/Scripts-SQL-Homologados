/* 
   Cursos	     : CST em Análise e Desenvolvimento de Sistemas
                   CST em Sistemas para Internet
			       BEL em Sistemas de Informação
			       BEL em Ciência da Computação
			       CST em BIG DATA
    Disciplina   : Banco de Dados
    Objetivo	 : Exercitar comandos DML.
                  Neste script veremos a sintaxe geral para inserir linhas 
				  (tuplas) em uma tabela no Banco de Dados, utilizando 
				  subqueries.
    Data		 : 
----------------------------------------------------------------------------------------------  
                                        Sintaxe para Oracle
----------------------------------------------------------------------------------------------	
*/

-- Criação de uma nova tabela

CREATE TABLE Nome_do_Schema.HISTORICO0224
(
    ra               NUMBER           NOT NULL,
    nomealuno        VARCHAR2(100)    NOT NULL,
    nomedisciplina   VARCHAR2(80)     NOT NULL,
    mediabimestral   NUMBER(5,2)      NOT NULL
);

-- Inserir os dados na nova tabela utilizando um SELECT

INSERT INTO Nome_do_Schema.HISTORICO0224 (ra, nomealuno, nomedisciplina, mediabimestral)
-- O resultado da consulta abaixo (Linhas 32 a 46 será inserida na tabela recem criada
SELECT 	A.ra, 
		A.nomealuno, 
		D.nomedisciplina, 
       (0.40 * B.notan1 + 0.60 * (0.90 * B.notan2 + B.notaaps)) AS mediabimestral
FROM Nome_do_Schema.ALUNO A, 
     Nome_do_Schema.BOLETIM B, 
     Nome_do_Schema.DISCIPLINA D, 
     Nome_do_Schema.CURSO C
-- Na linha 42, estamos estabelecendo a junção (IMPLICITA) das tabelas declaradas nas linhas 
-- 36 a 39
WHERE B.ra = A.ra
  AND B.coddisciplina = D.coddisciplina
  AND A.codcurso = C.codcurso
-- Filtrando apenas o curso cujo código é 120  
  AND A.codcurso = 120  -- No Oracle, números não precisam de aspas
-- Colocando em ordem (classificando) pelo nome da Disciplina
-- Considerando que não acrescentamos nenhum parametro à cláusula ORDER BY
-- significa que por default a ordenação será ASCendente
ORDER BY D.nomedisciplina;