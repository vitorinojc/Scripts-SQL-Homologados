/* 
-- Cursos	:
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, 
			 na tabela VALORCURSO 
-- Data: 
-- Aplica-se toda vez em que tiver a necessidade de inserir até 1000 tuplas
   O INSERT ALL faz parte do roll de instruções especifica do Oracle
   
   Observe que esta maneira de inserir um bloco de de linhas / tuplas não é
   muito prático. Note que as cláusulas SQL: INTO e VALUES, assim como a
   estrutura (codcurso,semletivo,ano,valor,majorado) da tabela e repetida
   tantas vezes quanto o número de linhas / tuplas que queremos incluir em
   determinada tabela.
   
*/
--
--
--
INSERT ALL
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES
		(120,1,2023,1302,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(121,1,2023,1796,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(122,1,2023,1229,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(123,1,2023,1704,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(124,1,2023,1417,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(125,1,2023,1481,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(126,1,2023,1693,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(127,1,2023,1584,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(128,1,2023,1712,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(129,1,2023,1358,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(130,1,2023,1297,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(131,1,2023,1659,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(132,1,2023,1350,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(133,1,2023,1691,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(134,1,2023,1371,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(135,1,2023,1394,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(136,1,2023,1217,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(137,1,2023,1779,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(138,1,2023,1572,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(139,1,2023,1541,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(140,1,2023,1784,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(141,1,2023,1348,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(142,1,2023,1303,'01/01/23')
	INTO C##T_TERNOITE.VALORCURSO (codcurso,semletivo,ano,valor,majorado)
	VALUES	
		(143,1,2023,1532,'01/01/23')
SELECT * FROM dual;
/* 
SELECT * FROM dual no final é necessário porque o Oracle requer um SELECT para completar a cláusula INSERT ALL
*/