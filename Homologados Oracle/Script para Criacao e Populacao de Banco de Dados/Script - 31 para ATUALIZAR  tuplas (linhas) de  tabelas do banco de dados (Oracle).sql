/* 
   Cursos	     	: CST em Análise e Desenvolvimento de Sistemas
					  CST em Sistemas para Internet
			          BEL em Sistemas de Informação
			          BEL em Ciência da Computação
			          CST em BIG DATA
    Disciplina   	: Banco de Dados
    Objetivo	 	: Exercitar comandos DML.
                      Neste script veremos a sintaxe geral para ALTERAR (UPDATE) informações em uma
				      COLUNA de uma tabela no Banco de Dados
    Data			: 
--------------------------------------------------------------------------------------- 
                                        Sintaxe Oracle
---------------------------------------------------------------------------------------	
*/
UPDATE Nome_do_Schema.BOLETIM
   SET notan1  = 3.5
   -- Observar que é possível, para o novo valor, utilizar expressões matemáticas.
      ,notan2  = notan2 + 2.5
      ,notaaps = notaaps * 0.9
 WHERE ra = 99999 AND coddisciplina = 1231