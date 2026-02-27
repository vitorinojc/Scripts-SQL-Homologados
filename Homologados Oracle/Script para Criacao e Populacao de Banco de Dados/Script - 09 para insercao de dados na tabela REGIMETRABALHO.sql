/*  
-- Cursos	:

-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
			 tabela REGIMETRABALHO 
-- Data		: 
    		 O INSERT ALL faz parte do roll de instruções proprietária do Oracle
			 (PL/SQL)
*/
-- 
--
--
INSERT ALL
	INTO C##T_TERNOITE.REGIMETRABALHO (codregime,regime,qtdehora)
	VALUES 
		(1,'Tempo Parcial',20)
	INTO C##T_TERNOITE.REGIMETRABALHO (codregime,regime,qtdehora)
	VALUES		
		(2,'Tempo Integral',40)
	INTO C##T_TERNOITE.REGIMETRABALHO (codregime,regime,qtdehora)
	VALUES		
		(3,'horista',12)
SELECT * FROM dual;		