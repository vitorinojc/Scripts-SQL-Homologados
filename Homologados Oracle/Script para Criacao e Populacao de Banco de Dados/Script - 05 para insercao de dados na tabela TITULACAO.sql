/*  - 
-- Cursos	:

-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
			 tabela TITULACAO 
-- Data		: 
    		 O INSERT ALL faz parte do roll de instruções proprietária do Oracle
			 (PL/SQL)
*/

--
INSERT ALL
	INTO C##T_TERNOITE.TITULACAO(codtitulacao,titulacao)
	VALUES
		(1,'Especialista')
	INTO C##T_TERNOITE.TITULACAO(codtitulacao,titulacao)
	VALUES		
		(2,'Master Business Administration')
	INTO C##T_TERNOITE.TITULACAO(codtitulacao,titulacao)
	VALUES		
		(3,'Mestrado')
	INTO C##T_TERNOITE.TITULACAO(codtitulacao,titulacao)
	VALUES		
		(4,'Doutorado')
	INTO C##T_TERNOITE.TITULACAO(codtitulacao,titulacao)
	VALUES		
		(5,'Pos-doutorado')
	INTO C##T_TERNOITE.TITULACAO(codtitulacao,titulacao)
	VALUES		
		(6,'Livre-docencia')
--SELECT * FROM dual;	