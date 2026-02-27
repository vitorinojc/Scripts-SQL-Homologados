/* 
   Cursos	     : CST em Análise e Desenvolvimento de Sistemas
                   CST em Sistemas para Internet
			       BEL em Sistemas de Informação
			       BEL em Ciência da Computação
			       CST em BIG DATA
    Disciplina   : Banco de Dados

    Data         : 
	Objetivo	 : Exercitar instruções DML para DELETAR linhas (tuplas) de uma tabela do
	               banco de dados.
--------------------------------------------------------------------------------------
                                            Sintaxe Oracle
---------------------------------------------------------------------------------------	
1) Selecionar o Schema / Usuário alvo da ação
2) Aplicar a instrução DELETE

DELETE FROM [Nome do schema].[Nome da tabela]

3) Inserir as retrições
WHERE [restrições] 

É importante declarar as restrições, sob pena do Oracle
excluir todas as linhas (tuplas) do schema e tabela definidos

--*/

DELETE FROM [Nome do Schema].[ALUNO]
WHERE ra=100061
