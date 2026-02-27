/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na tabela
             FACULDADE 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
-- Abertura do banco de dado
USE BDFmuQuiManha;
--
INSERT INTO tQuiManha.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
VALUES 
(450,'FEA','Faculdade de Economia e Administracao',650,'Avenida Corifeu de Azevedo Marques, 1517 - Butantan, Sao Paulo - SP'),
(451,'FMV','Faculdade de Medicina Veterinaria',651,'Rua Monte Alegre, 517 - Perdizes, Sao Paulo - SP'),
(452,'FTI','Faculdade de Tecnologia da Informacao',652,'Rua Cesario Galero, 448/475 - Tatuap‚, Sao Paulo - SP'),
(453,'FMD','Faculdade de Medicina',653,'Rua Isabel Schmidt, 349 - Santo Amaro, Sao Paulo - SP'),
(454,'FDIR','Faculdade de Direito',654,'Rua Artur de Azevedo, 1633 - 300 - Pinheiros, Sao Paulo - SP'),
(455,'FME','Faculdade de Matematica e Estatistica',655,'Rua Gen. Newton Estilac Leal, 354 - Pestana, Osasco'),
(456,'FLL','Faculdade de Linguas e Letras',656,'Alameda Tocantins, 75 - Alphaville Indl - Barueri, Sao Paulo - SP'),
(457,'FPG','Faculdade de Educacao',650,'Av. da Universidade, 308 - Cep.: 05508-040 Cidade Universitária - São Paulo/SP),
(458,'HGE','Faculdade de Filosofia e Ciências Humanas',650,'Avenida Professor Lineu Prestes, 338, Cidade Universitária, São Paulo - SP, CEP 05508-0004');