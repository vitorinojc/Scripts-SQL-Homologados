/*
-- Cursos	:

-- Objetivo	: Inserir um grupo de tuplas no banco de dados criado em sala, na
		     tabela CURSO 
-- Data		: 
-- SGBD		: IBM DB2 versão 12.1.1
-- Aplica-se toda vez em que houver a necessidade de inserir mais de 1 e menos de
   1001 tuplas / linhas
-- 
-- A inserção múltipla é feita utilizando a sintaxe:
   INSERT INTO tabela (colunas) VALUES (valores1), (valores2), ..., (valoresN);

   Isso permite inserir várias linhas com um único comando `INSERT`.
-- 
   Em DB2, define-se o schema diretamente:
	INSERT INTO AULADB.CURSO; ou 
	via SET CURRENT SCHEMA.
	SET CURRENT SCHEMA = AULADB

   Obs:
   - Certifique-se de estar utilizando o schema correto com `SET CURRENT SCHEMA`.
   - As datas devem estar no formato 'YYYY-MM-DD' ou ser convertidas com `DATE`.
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