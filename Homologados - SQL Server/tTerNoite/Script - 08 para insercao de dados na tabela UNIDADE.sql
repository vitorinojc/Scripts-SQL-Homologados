/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em An·lise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de InformaÁ„o
			 BEL em CiÍncia da ComputaÁ„o
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala,
   na tabela UNIDADE 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruÁıes SQL/ISO
*/
-- Abertura do banco de dado
USE BDFmuTerNoite;
--
INSERT INTO tTerNoite.UNIDADE (codunidade, nomeunidade)
VALUES 
(650,'BUTANTAN'),
(651,'PERDIZES'),
(652,'TATUAPê…'),
(653,'SANTO AMARO'),
(654,'PINHEIROS'),
(655,'OSASCO'),
(656,'BARUERI'),
(657,'BRIGADEIRO'),
(658,'LIBERDADE'),
(659,'VILA MARIANA'),
(660,'PONTE ESTAIADA');