/* 
-- Cursos	:
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, 
			 na tabela BOLSA 
-- Data: 
-- Aplica-se toda vez em que tiver a necessidade de inserir acima de 1000 tuplas
   O INSERT ALL faz parte do roll de instruções proprietária do Oracle (PL/SQL)
*/
---
---
---
INSERT ALL
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES
		(100,'FIES',1.00)
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES		
		(101,'PROUNI',0.80)
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES		
		(102,'RECPROP',0.60)
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES		
		(103,'PRAVALER',0.50)
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES		
		(104,'CNPq',1.00)
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES		
		(105,'CONVENIO',0.50)
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES		
		(106,'FinBank', 0.75)
	INTO C##T_TERNOITE.BOLSA (codbolsa,tipobolsa,esconto)
	VALUES		
		(99,'Integral',0.00)
SELECT * FROM dual;
/* 
SELECT * FROM dual no final é necessário porque o Oracle requer um SELECT para completar a cláusula INSERT ALL
*/