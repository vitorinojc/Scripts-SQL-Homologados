/*
	Cursos	:
			 
	Objetivo:Inserir uma tupla no banco de dados criado em sala, na
		     tabela CURSO 
	Data	: 
	SGBD	:IBM-DB2 versão 12.1.1 e posteriores
	Aplica-se toda vez em que tiver a necessidade de inserir apenas uma tupla/linha
	
	Esta é uma limitação imposta pelo padrão SQL/ANSI/ISO
	O IBM-DB2, historicamente, preferiu aderir estritamente ao padrão,limitando o INSERT
	em uma única instrução.
	
   O INSERT faz parte do roll de instruções SQL/ANSI/ISO
*/

/* 	A sintaxe, padrão SQL/ISO é a seguinte:
	
	INSERT INTO (Nome do Schema).(Nome da tabela) (Relação das colunas que receberão informações)
	Na declaração das colunas deve-se observar a mesma ordem estabelecida no momento da criação da tabela.
	Na sequência inserir a cláusula VALUES.
	Na linha seguinte à declaração da clásula VALUES, deve-se:
	apor o parentese "(";
	inserir os valores separados por vírgula
	após a inserção do valor relativo à última coluna dever encerrar a linha (tupla) com
	parentese ")" seguido de ponto e virgula ";"
	
	Obs1: Por default o IBM-DB2 confirma automaticamente as instruções
	      DML(INSERT, UPDATE, DELETE), isto é, o AUTOCOMMIT é configurado como "ON"
		  Nesta situação se uma instrução isolada ou dentro de um bloco, falhar, nenhuma
		  linha será confirmada, isto é sofrerá a ação de um ROLLBACK.
	Obs2: Note que estamos utilizando uma sintaxe com a qualificação do schema, isto é,
          [nome schema].[nome da tabela]
          No entanto, você pode preferir usar a instrução sem qualificação de schema, 
		  definindo o schema no início do script:
          ALTER SESSION SET CURRENT_SCHEMA = [nome do schema];
          Com esta declaração no inicio de cada script INSERT INTO, você não precisa 
          qualificar o schema, ficando assim a sintaxe: 
		  INSERT INTO [nome da tabela](definição das colunas) VALUES (valores das colunas)		  
*/
INSERT INTO AULADB.CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
VALUES
(120,'ADM','Bacharelado em Administração',9,'2010-02-17','2019-02-17',4);