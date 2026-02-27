/* 
-- Cursos	:
			 
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
			 tabela PAGAMENTO 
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
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 
		(11;3;1;1;1;50;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(12;1;1;2;2;60;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(13;3;2;1;3;70;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(14;1;2;2;4;80;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(15;2;2;3;5;90;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(16;3;3;1;6;110;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(17;1;3;2;7;120;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(18;2;3;3;8;130;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(19;4;3;4;9;140;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(20;3;4;1;10;160;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(21;1;4;2;11;170;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(22;2;4;3;12;180;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(23;4;4;4;13;190;0.05;0.166666667)
	INTO C##T_TERNOITE.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao,nivel,codcarreira,valorhoraaula,horaatividade,DSR)
	VALUES 		
		(24;3;5;1;14;220;0.05;0.166666667)
SELECT * FROM dual,
/*	A declaração SELECT * FROM dual, no comando INSERT ALL, está essencialmente 
	dizendo ao banco de dados que não precisa buscar dados de outra tabela. 
	Em vez disso, o objetivo principal é inserir os dados especificados 
	diretamente. Isso é útil em situações onde você deseja inserir múltiplas 
	linhas em uma tabela de uma só vez, sem precisar de uma tabela de origem 
	para os dados.
*/