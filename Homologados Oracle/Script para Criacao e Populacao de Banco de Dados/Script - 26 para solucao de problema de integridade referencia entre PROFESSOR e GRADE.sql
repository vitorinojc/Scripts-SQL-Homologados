/* 
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Resolver o problema de violacao de integridade referencial
--           entre as tabelas PROFESSOR e GRADE
-- Data: 
-- O INSERT ALL faz parte do roll de instruções PL/SQL do Oracle Database
*/

INSERT ALL

	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100002,'Milton Nascimento Travessia','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100084,'Francisco Buarque de Holanda Geni','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100098,'Magali Costa Mauricio de Souza','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100322,'Maria Bhetania Carcara Veloso','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100358,'Caetano Vela Veloso Alegria Alegria','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100378,'Gilberto Gil Procissão','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100448,'João Bossa Nova Gilberto','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100465,'Thompson Brasileiro Jobim Sabia','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100561,'Geraldo Vandre Follow of Flowers','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100750,'Eduardo Lobo do Canto Triste','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100751,'Vinicius Poetinha de Moraes','ESPECIALISTA',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100752,'Antonio Pecci Tokinho Filho','ESPECIALISTA',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100754,'Elis Pimentinha Regina Carcara','MESTRE',218)
	INTO PROFESSOR(codprofessor,nomeprof,titulacao,coddepto)
	VALUES
		(100756,'Dorival Maracangaia Caymmi','ESPECIALISTA',218)
SELECT * FROM dual;
/*	A declaração SELECT * FROM dual; no comando INSERT ALL, está essencialmente 
	dizendo ao banco de dados que não precisa buscar dados de outra tabela. 
	Em vez disso, o objetivo principal é inserir os dados especificados 
	diretamente. Isso é útil em situações onde você deseja inserir múltiplas 
	linhas em uma tabela de uma só vez, sem precisar de uma tabela de origem 
	para os dados.
*/		