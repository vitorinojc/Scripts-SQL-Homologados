/*  - 
-- Cursos	:
 
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
			 tabela DEPARTAMENTO 
-- Data		: 
    		 O INSERT ALL faz parte do roll de instruções proprietária do Oracle
			 (PL/SQL)
*/
-- 
--
--
INSERT ALL 
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 
		('211','Matemática','311','100368')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('212','Sistemas da Informação','312','100304')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('213','Ciência da Computacao','313','100032')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('214','Comunicação e Expressão','314','100333')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('215','Administração','315','5')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('216','Ciências Contabeis','316','100216')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('217','Tecnologia da Informacao','317','100576')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('218','Pedagogia','318','100145')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('219','Historia','319','100018')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('220','Geografia','320','100026')
	INTO C##T_TERNOITE.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
	VALUES 		
		('221','Tecnologia da Gestao','321','100710')
SELECT * FROM dual;	
/* 
	SELECT * FROM dual no final é necessário porque o Oracle requer um SELECT para 
	completar a cláusula INSERT ALL
	Incluir um SELECT * FROM dual ao final de um script pode ser útil para confirmar 
	que o script executou até o final sem erros. 
*/	