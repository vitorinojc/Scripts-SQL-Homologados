/* 
   Cursos	     : CST em Análise e Desenvolvimento de Sistemas
                   CST em Sistemas para Internet
			       BEL em Sistemas de Informação
			       BEL em Ciência da Computação
			       CST em BIG DATA
    Data         : 
    Disciplina   : Banco de Dados
    Objetivo	 : Exercitar instruções DML para DELETAR linhas (tuplas) de uma tabela do
	               banco de dados utilizando subqueries com operador IN da teoria dos 
				   conjuntos.

---------------------------------------------------------------------------------------
                                            Sintaxe Oracle
---------------------------------------------------------------------------------------	
1) Definir a conexão onde está o usuário/schema e banco de dados.
2) Aplicar a instrução DELETE
DELETE FROM Nome_do_Schema.ALUNO
3) Inserir as restrições
WHERE [restrições] -- É importante declarar as restrições, sob pena do Oracle
                      excluir todas as linhas (tuplas) do esquema e tabela definidos
*/

DELETE FROM Nome_do_Schema.ALUNO
WHERE ra IN (
				SELECT ra
				FROM Nome_do_Schema.ALUNO
				WHERE codcurso = '123'
			);
