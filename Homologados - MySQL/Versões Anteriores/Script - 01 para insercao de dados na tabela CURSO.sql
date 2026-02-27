/* Centro Universitário FMU
-- CURSOS		:	BEL.EM CIENCIA DA COMPUTACAO	
					BEL.EM SISTEMAS DE INFORMACAO
					CST EM ANALISE E DESENVOLVIMENTO DE SISTEMAS
					CST EM GESTAO DA TECNOLOGIA DA INFORMACAO
					CST EM BIG DATA E INTELIGÊNCIA ANALÍTICA
					CST EM ANALISE E DESENVOLVIMENTO DE SISTEMAS - HIBRIDO
					CST EM GESTAO DA TECNOLOGIA DA INFORMACAO - HIBRIDO
					CTS EM SISTEMAS PARA INTERNET
-- DISCIPLINA	:- Banco de Dados I
-- OBJETIVO do SCRIPT: POPULAR TABELAS
-- INSERÇÃO DE DADOS NA TABELA CURSO
-- Banco de Dados Já foi Criado anteriormente
*/
-- Abertura do banco de dados
USE mYsql_teste;
---
INSERT INTO grp01.CURSO (codcurso, nomecurso, integralizacao, autorizacao, reconhecimento)
VALUES
('121','CST em Análise e Desenvolvimento de Sistemas','6',str_to_date('02/01/2009','%m/%d/%Y'),str_to_date('07/21/2011','%m/%d/%Y')),
('126','CST em Banco de Dados','6',str_to_date('02/01/2010','%m/%d/%Y'),str_to_date('07/20/2012','%m/%d/%Y')),
('127','CST em Redes de Computadores','6',str_to_date('08/05/2009','%m/%d/%Y'),str_to_date('01/22/2012','%m/%d/%Y')),
('120','Bacharelado em Ciência da Computação','9',str_to_date('02/06/2009','%m/%d/%Y'),str_to_date('01/16/2013','%m/%d/%Y')),
('123','Bacharelado em Sistemas de Informação','9',str_to_date('08/10/2008','%m/%d/%Y'),str_to_date('07/20/2012','%m/%d/%Y')),
('122','Bacharelado em Administração','9',str_to_date('02/12/2008','%m/%d/%Y'),str_to_date('01/22/2012','%m/%d/%Y')),
('124','Bacharelado em Ciências Contábeis','9',str_to_date('08/16/2007','%m/%d/%Y'),str_to_date('07/26/2011','%m/%d/%Y')),
('125','Bacharelado em Pedagogia','9',str_to_date('02/17/2007','%m/%d/%Y'),str_to_date('01/27/2011','%m/%d/%Y')),
('128','CST em Gestão da Tecnologia da Informação','6',str_to_date('09/17/2015','%m/%d/%Y'),str_to_date('09/27/2017','%m/%d/%Y')),
('129','CST em Sistemas Para Internet','6',str_to_date('09/17/2010','%m/%d/%Y'),str_to_date('09/27/2014','%m/%d/%Y')),
('130','Licenciatura em Pedagogia','6',str_to_date('09/17/2006','%m/%d/%Y'),str_to_date('09/27/2017','%m/%d/%Y')),
('131','CST em Secretariado Executivo','3',str_to_date('09/17/2005','%m/%d/%Y'),str_to_date('09/27/2017','%m/%d/%Y'));
('131','CST em Big Data e Inteligencia Analitica','3',str_to_date('09/17/2018','%m/%d/%Y'),str_to_date('09/27/2020','%m/%d/%Y'));
