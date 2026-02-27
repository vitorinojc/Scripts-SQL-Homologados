/*
-- Cursos	:
 			 
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
		     tabela CURSO 
-- Data: 
-- SGBD: Oracle versão 12 e posteriores
-- Aplica-se toda vez em que tiver a necessidade de inserir mais de 1 e  menos de
   1000 tuplas / linhas
-- Em tese, no Oracle não existe esta limitação de linhas / tuplas, contudo, para
-- ultrapassar este limite, considere:
	Tamanho da Sentença SQL: 
		O Oracle tem um limite de 65.536 bytes para o tamanho total de uma instrução SQL. Portanto, se a quantidade de dados a ser inserida exceder esse limite, a instrução pode falhar. Esse limite é aplicado ao tamanho da instrução SQL em si, incluindo o texto da query e o espaço necessário para os dados.

	Tamanho do Bloco de Dados: 
		O limite para o tamanho do bloco de dados depende da configuração do banco de dados e da quantidade de memória disponível. Inserir um grande número de linhas em uma única instrução pode levar ao erro de falta de memória (ORA-04031) especialmente se a operação envolver muitos dados ou for muito complexa.
   O INSERT faz parte do roll de instruções SQL/ISO
*/

/* 	A sintaxe, Oracle é a seguinte:
	INSERT ALL 
		INTO CURSO (codcurso, siglacurso, nomecurso, integralizacao, autorizacao, reconhecimento, notarec) 
		VALUES 
		(120, 'ADM', 'Bacharelado em Administração', 9, '17/02/10', '17/02/19', 4)" 
    Cuidados:
		Na declaração das colunas deve-se observar a mesma ordem estabelecida no momento da criação da tabela.
		Na sequência inserir a cláusula VALUES.
		Na linha seguinte à declaração da clásula VALUES, deve-se:
		apor o parentese "(";
		inserir os valores separados por vírgula
		após a inserção do valor relativo à última coluna dever encerrar a linha (tupla) com parentese ")" 
		Caso tenha mais de uma linha para ser inserida, deve-se repetir a linha 25 a cláusula VALUE e apor novos valores"
		Apos a última tupla/linha é necessário finalizar com SELECT * FROM dual;
		SELECT * FROM dual no final é necessário porque o Oracle requer um SELECT para completar a cláusula INSERT ALL
    
	Obs		: 
		Note que não estamos utilizando uma sintaxe com a qualificação do 
	    schema, isto é,INSERT ALL INTO [nome schema].[nome da tabela]
        No lugar estamos utilizando a declaração:
              ALTER SESSION SET CURRENT_SCHEMA = [nome do schema];
        Com esta declaração no inicio de cada script INSERT ALL INTO, você 
	    não precisa qualificar o schema, ficando assim a sintaxe: 
		INSERT ALL INTO [nome da tabela](definição das colunas) VALUES (valores das colunas)
*/
ALTER SESSION SET CURRENT_SCHEMA = APP_USER;

INSERT ALL
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(121,'CCOMP','Bacharelado em Ciência da Computação',9,'23/09/95','23/09/04',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(122,'CCONT','Bacharelado em Ciências Contábeis',9,'02/02/80','02/02/89',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(123,'MATE','Bacharelado em Matemática',9,'24/01/94','24/01/03',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(124,'PEDA','Bacharelado em Pedagogia',9,'28/06/82','28/06/91',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(125,'SISINF','Bacharelado em Sistemas de Informação',9,'03/02/14','03/02/23',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(126,'ADSI','CST em Análise e Desenvolvimento de Sistemas',6,'25/08/98','25/08/04',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(127,'BD','CST em Banco de Dados',6,'22/01/85','22/01/91',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(128,'BDIA','CST em Big Data e Inteligência Analítica',6,'27/02/01','27/02/07',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(129,'BLCD','CST em Blockchain e Criptografia Digital',6,'12/12/85','12/12/91',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(130,'ICCN','CST em Internet das Coisas e Computação em Nuvem',6,'13/12/88','13/12/94',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(131,'JGDI','CST em Jogos Digitais',6,'22/08/19','22/08/25',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(132,'REDES','CST em Redes de Computadores',6,'16/06/00','16/06/06',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(133,'SECEX','CST em Secretariado Executivo',6,'07/03/94','07/03/00',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(134,'SGIN','CST em Segurança da Informação',6,'12/11/91','12/11/97',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(135,'SIDM','CST em Sistemas para Internet (Desenvolvimento Mobile)',6,'16/06/92','16/06/98',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(136,'ENCP','Engenharia da Computação',6,'14/10/81','14/10/87',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(137,'LIPE','Licenciatura em em Pedagogia',6,'26/05/82','26/05/88',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(138,'LICM','Licenciatura em Matemática',6,'31/08/94','31/08/00',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(139,'GTI','CST em Gestão da Tecnologia da Informação',6,'31/08/95','31/08/01',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(140,'RH','CST em Recursos Humanos',6,'31/08/96','31/08/01',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(141,'GFIN','CST em Gestão Financeira',6,'31/08/97','31/08/03',4)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(142,'LOG','CST em Logistica e Transportes',6,'31/08/98','31/08/04',5)
	INTO CURSO (codcurso,siglacurso,nomecurso,integralizacao,autorizacao,reconhecimento,notarec)
	VALUES
	(143,'MARK','CST em Gestão em Marketing',6,'31/08/99','31/08/05',5)
SELECT * FROM dual;
/* 
SELECT * FROM dual no final é necessário porque o Oracle requer um SELECT para completar a cláusula INSERT ALL
*/