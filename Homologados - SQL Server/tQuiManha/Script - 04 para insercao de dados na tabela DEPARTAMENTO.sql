/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na tabela
             DEPARTAMENTO 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
-- Abertura do banco de dado
USE BDFmuQuiManha;
--
INSERT INTO tQuiManha.DEPARTAMENTO (coddepto,nomedepto,codfaculdade,codcoordenador)
VALUES 
('211','Matemática','455','100368'),
('212','Sistemas da Informação','452','100304'),
('213','Ciência da Computacao','452','100032'),
('214','Comunicação e Expressão','456','100333'),
('215','Administração','450','5'),
('216','Ciências Contabeis','450','100216'),
('217','Tecnologia da Informacao','452','100576'),
('218','Pedagogia','457','100145'),
('219','Historia','458','100018'),
('220','Geografia','458','100026'),
('221','Tecnologia da Gestao','450','100710');