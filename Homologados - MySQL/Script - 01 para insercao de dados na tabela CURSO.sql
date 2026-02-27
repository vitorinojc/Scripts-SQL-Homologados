/* FMU - Faculdades Metropolitanas Unidas
   Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
   Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na tabela
             CURSO 
   Data: Segundo Semestre 2021
   Aplica-se toda vez em que tiver a necessidade de inserir acima de 1000 tuplas
   O INSERT faz parte do roll de instruções SQL/ISO
*/

-- Abertura do banco de dados
   USE BancoDadosFMU20212;
#
INSERT INTO grp01.CURSO (codcurso, siglacurso, nomecurso, integralizacao, autorizacao, reconhecimento, notarec)
VALUES
(120,'ADM','Bacharelado em AdministraÃ§o',9,str_to_date('17/02/2010','%d/%m/%Y'),str_to_date('17/02/2019','%d/%m/%Y'),4),
(121,'CCOMP','Bacharelado em Ciência da Computação',9,str_to_date('23/09/1995','%d/%m/%Y'),str_to_date('23/09/2004','%d/%m/%Y'),5),
(122,'CCONT','Bacharelado em Ciências Contábeis',9,str_to_date('02/02/1980','%d/%m/%Y'),str_to_date('02/02/1989','%d/%m/%Y'),4),
(123,'MATE','Bacharelado em Matemática',9,str_to_date('24/01/1994','%d/%m/%Y'),str_to_date('24/01/2003','%d/%m/%Y'),4),
(124,'PEDA','Bacharelado em Pedagogia',9,str_to_date('28/06/1982','%d/%m/%Y'),str_to_date('28/06/1991','%d/%m/%Y'),4),
(125,'SISINF','Bacharelado em Sistemas de Informação',9,str_to_date('03/02/2014','%d/%m/%Y'),str_to_date('03/02/2023','%d/%m/%Y'),4),
(126,'ADSI','CST em Análise e Desenvolvimento de Sistemas',6,str_to_date('25/08/1998','%d/%m/%Y'),str_to_date('25/08/2004','%d/%m/%Y'),5),
(127,'BD','CST em Banco de Dados',6,str_to_date('22/01/1985','%d/%m/%Y'),str_to_date('22/01/1991','%d/%m/%Y'),4),
(128,'BDIA','CST em Big Data e Inteligência Analítica',6,str_to_date('27/02/2001','%d/%m/%Y'),str_to_date('27/02/2007','%d/%m/%Y'),5),
(129,'BLCD','CST em Blockchain e Criptografia Digital',6,str_to_date('12/12/1985','%d/%m/%Y'),str_to_date('12/12/1991','%d/%m/%Y'),5),
(130,'ICCN','CST em Internet das Coisas e Computação em Nuvem',6,str_to_date('13/12/1988','%d/%m/%Y'),str_to_date('13/12/1994','%d/%m/%Y'),5),
(131,'JGDI','CST em Jogos Digitais',6,str_to_date('22/08/2019','%d/%m/%Y'),str_to_date('22/08/2025','%d/%m/%Y'),4),
(132,'REDES','CST em Redes de Computadores',6,str_to_date('16/06/2000','%d/%m/%Y'),str_to_date('16/06/2006','%d/%m/%Y'),5),
(133,'SECEX','CST em Secretariado Executivo',6,str_to_date('07/03/1994','%d/%m/%Y'),str_to_date('07/03/2000','%d/%m/%Y'),4),
(134,'SGIN','CST em Segurança da Informação',6,str_to_date('12/11/1991','%d/%m/%Y'),str_to_date('12/11/1997','%d/%m/%Y'),4),
(135,'SIDM','CST em Sistemas para Internet (Desenvolvimento Mobile)',6,str_to_date('16/06/1992','%d/%m/%Y'),str_to_date('16/06/1998','%d/%m/%Y'),4),
(136,'ENCP','Engenharia da Computação',6,str_to_date('14/10/1981','%d/%m/%Y'),str_to_date('14/10/1987','%d/%m/%Y'),5),
(137,'LIPE','Licenciatura em em Pedagogia',6,str_to_date('26/05/1982','%d/%m/%Y'),str_to_date('26/05/1988','%d/%m/%Y'),4),
(138,'LICM','Licenciatura em Matemática',6,str_to_date('31/08/1994','%d/%m/%Y'),str_to_date('31/08/2000','%d/%m/%Y'),5),
(139,'GTI','CST em Gestão da Tecnologia da Informação',6,str_to_date('31/08/1995','%d/%m/%Y'),str_to_date('31/08/2001','%d/%m/%Y'),5),
(140,'RH','CST em Recursos Humanos',6,str_to_date('31/08/1996','%d/%m/%Y'),str_to_date('31/08/2001','%d/%m/%Y'),4),
(141,'GFIN','CST em Gestão Financeira',6,str_to_date('31/08/1997','%d/%m/%Y'),str_to_date('31/08/2003','%d/%m/%Y'),4),
(142,'LOG','CST em Logistica e Transportes',6,str_to_date('31/08/1998','%d/%m/%Y'),str_to_date('31/08/2004','%d/%m/%Y'),5),
(143,'MARK','CST em Gestão em Marketing',6,str_to_date('31/08/1999','%d/%m/%Y'),str_to_date('31/08/2005','%d/%m/%Y'),5);