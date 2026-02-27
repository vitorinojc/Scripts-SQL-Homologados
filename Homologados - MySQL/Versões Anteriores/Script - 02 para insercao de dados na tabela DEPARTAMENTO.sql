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
-- INSERÇÃO DE DADOS NA TABELA DEPARTAMENTO
-- Banco de Dados Já foi Criado anteriormente
*/
-- Abertura do banco de dado
USE mysql_teste;
--
INSERT INTO grp01.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
VALUES ('211','Matemática','311','411'),
('212','Sistemas da Informação','312','412'),
('213','Ciência da Computacao','313','413'),
('214','Comunicação e Expressão','314','414'),
('215','Administração','315','415'),
('216','Ciências Contabeis','316','416'),
('217','Tecnologia da Informacao','317','417'),
('218','Pedagogia','318','418'),
('219','Historia','319','419'),
('220','Geografia','320','420'),
('221','Tecnologia da Gestao','321','421');