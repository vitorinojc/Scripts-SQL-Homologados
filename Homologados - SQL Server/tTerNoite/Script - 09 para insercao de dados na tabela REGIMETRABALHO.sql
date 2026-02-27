/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala,
   na tabela REGIMETRABALHO 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
-- Abertura do banco de dado
USE BDFmuTerNoite;
--
INSERT INTO tTerNoite.REGIMETRABALHO (codregime,regime,qtdehora)
VALUES 
(1,'Tempo Parcial',20),
(2,'Tempo Integral',40),
(3,'horista',12);