/* 	Script			: insert_curso_db2.sql
	Objetivo		: Inserir uma tupla ou mais na tabela CURSO no IBM DB2
	Data de Criação	: 19/05/2025
	Autor			: Usuário Exemplo
	SGBD			: IBM DB2
	Versão do SGBD	: 12.1.1 e posterior
	Sistema Operacional 
	Suportado		: Windows,Linux (RHEL, SLES, Ubuntu)
	CPU				: Intel Xeon
	Família da CPU	: x86_64
	Número de Cores	: 8
	Memória RAM		: 16 GB
	Obs				: Esta é a sintaxe para INSERT mais de uma linha em uma tabela.
	                  Este é um padrão SQL/ANSI/ISO desde o padrão SQL:1999
					  Essa extensão, chamada "row value constructor list" , permite 
					  especificar uma lista de tuplas na cláusula VALUES , 
					  separadas por vírgulas, sendo a última linha do script finalizada
					  com ";" ponto e vírgula.
					  Em tese o valor limite para o numero de linhas é de 37.767 
					  valores ou 2 MiB para o tamanho do script.
	Obs 2			: Um cuidado com os valores de cada tupla é com os campos/colunas
                      DATA. O IBM DB2 segue o padrão ISO 8601, isto é, o formato
					  YYYY-MM-DD 	
					  Para usar formatos não-ISO, você pode especificar explicitamente o 
					  formato com funções como TO_DATE
					  Exemplo
					  INSERT INTO AulaDB.VALORCURSO (codcurso, semletivo, ano, valor, majorado)
					  VALUES (120, 1, 2023, 1302.00, TO_DATE('01/01/23', 'DD/MM/YY'));

  
   obs 3			: No DB2, define-se o schema diretamente:
						INSERT INTO AULADB.CURSO; ou 
						via SET CURRENT SCHEMA.
						SET CURRENT SCHEMA = AULADB

   Obs:
   - Certifique-se de estar utilizando o schema correto com `SET CURRENT SCHEMA`.
			
*/

-- Define o schema atual.
SET CURRENT SCHEMA = AULADB;

-- Inserção de múltiplas linhas na tabela CURSO.
INSERT INTO CURSO 
    (codcurso, siglacurso, nomecurso, integralizacao, autorizacao, reconhecimento, notarec)
VALUES
    (121, 'CCOMP', 'Bacharelado em Ciência da Computação', 9, DATE('1995-09-23'), DATE('2004-09-23'), 5),
    (122, 'CCONT', 'Bacharelado em Ciências Contábeis', 9, DATE('1980-02-02'), DATE('1989-02-02'), 4),
    (123, 'MATE', 'Bacharelado em Matemática', 9, DATE('1994-01-24'), DATE('2003-01-24'), 4),
    (124, 'PEDA', 'Bacharelado em Pedagogia', 9, DATE('1982-06-28'), DATE('1991-06-28'), 4),
    (125, 'SISINF', 'Bacharelado em Sistemas de Informação', 9, DATE('2014-02-03'), DATE('2023-02-03'), 4),
    (126, 'ADSI', 'CST em Análise e Desenvolvimento de Sistemas', 6, DATE('1998-08-25'), DATE('2004-08-25'), 5),
    (127, 'BD', 'CST em Banco de Dados', 6, DATE('1985-01-22'), DATE('1991-01-22'), 4),
    (128, 'BDIA', 'CST em Big Data e Inteligência Analítica', 6, DATE('2001-02-27'), DATE('2007-02-27'), 5),
    (129, 'BLCD', 'CST em Blockchain e Criptografia Digital', 6, DATE('1985-12-12'), DATE('1991-12-12'), 5),
    (130, 'ICCN', 'CST em Internet das Coisas e Computação em Nuvem', 6, DATE('1988-12-13'), DATE('1994-12-13'), 5),
    (131, 'JGDI', 'CST em Jogos Digitais', 6, DATE('2019-08-22'), DATE('2025-08-22'), 4),
    (132, 'REDES', 'CST em Redes de Computadores', 6, DATE('2000-06-16'), DATE('2006-06-16'), 5),
    (133, 'SECEX', 'CST em Secretariado Executivo', 6, DATE('1994-03-07'), DATE('2000-03-07'), 4),
    (134, 'SGIN', 'CST em Segurança da Informação', 6, DATE('1991-11-12'), DATE('1997-11-12'), 4),
    (135, 'SIDM', 'CST em Sistemas para Internet (Desenvolvimento Mobile)', 6, DATE('1992-06-16'), DATE('1998-06-16'), 4),
    (136, 'ENCP', 'Engenharia da Computação', 6, DATE('1981-10-14'), DATE('1987-10-14'), 5),
    (137, 'LIPE', 'Licenciatura em em Pedagogia', 6, DATE('1982-05-26'), DATE('1988-05-26'), 4),
    (138, 'LICM', 'Licenciatura em Matemática', 6, DATE('1994-08-31'), DATE('2000-08-31'), 5),
    (139, 'GTI', 'CST em Gestão da Tecnologia da Informação', 6, DATE('1995-08-31'), DATE('2001-08-31'), 5),
    (140, 'RH', 'CST em Recursos Humanos', 6, DATE('1996-08-31'), DATE('2001-08-31'), 4),
    (141, 'GFIN', 'CST em Gestão Financeira', 6, DATE('1997-08-31'), DATE('2003-08-31'), 4),
    (142, 'LOG', 'CST em Logistica e Transportes', 6, DATE('1998-08-31'), DATE('2004-08-31'), 5),
    (143, 'MARK', 'CST em Gestão em Marketing', 6, DATE('1999-08-31'), DATE('2005-08-31'), 5);