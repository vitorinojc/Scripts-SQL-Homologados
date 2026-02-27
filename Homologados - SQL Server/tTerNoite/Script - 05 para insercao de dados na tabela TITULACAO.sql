/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na tabela
             TITULACAO 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
-- Abertura do banco de dado
USE BDFmuTerNoite;
--
INSERT INTO tTerNoite.TITULACAO(codtitulacao,titulacao)
VALUES
(1,'Especialista'),
(2,'Master Business Administration'),
(3,'Mestrado'),
(4,'Doutorado'),
(5,'Pos-doutorado'),
(6,'Livre-docencia');
