/* 
-- Cursos	:

-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
			 tabela ESTADOCIVIL 
-- Data		: 
    		 O INSERT ALL faz parte do roll de instruções proprietária do Oracle
			 (PL/SQL)

			 Lembre-se que pelo padrão SQL/ANSI/ISO só é possível inserir Uma
			 linha/tupla por vez, justamente para dar suporte às operações CRUD
*/
-- 
--
--
INSERT ALL
	INTO C##T_TERNOITE.ESTADOCIVIL (codecivil, estadocivil)
	VALUES 
		(1,'casado')
	INTO C##T_TERNOITE.ESTADOCIVIL (codecivil, estadocivil)
	VALUES 		
		(2,'divorciado')
	INTO C##T_TERNOITE.ESTADOCIVIL (codecivil, estadocivil)
	VALUES 		
		(3,'separado')
	INTO C##T_TERNOITE.ESTADOCIVIL (codecivil, estadocivil)
	VALUES 		
		(4,'solteiro')
	INTO C##T_TERNOITE.ESTADOCIVIL (codecivil, estadocivil)
	VALUES 		
		(5,'viuvo')
SELECT * FROM dual;
/*	A declaração SELECT * FROM dual; no comando INSERT ALL, está essencialmente 
	dizendo ao banco de dados que não precisa buscar dados de outra tabela. 
	Em vez disso, o objetivo principal é inserir os dados especificados 
	diretamente. Isso é útil em situações onde você deseja inserir múltiplas 
	linhas em uma tabela de uma só vez, sem precisar de uma tabela de origem 
	para os dados.
*/