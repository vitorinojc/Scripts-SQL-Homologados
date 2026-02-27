/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na tabela
             BOLSA 
-- Data: Segundo Semestre 2023
-- Aplica-se toda vez em que tiver a necessidade de inserir acima de 1000 tuplas
   O INSERT faz parte do roll de instruções SQL/ISO
*/
USE BDFmuTerNoite;
-- Abertura do banco de dados
--
--SET LANGUAGE us_english; -- Set"ando" a data do sistema que está no formato Portugues para o formato Ingles
--SET DATEFORMAT dmy
---
INSERT INTO tTerNoite.BOLSA (codbolsa,tipobolsa,esconto)
VALUES
(100,'FIES',1.00),
(101,'PROUNI',0.80),
(102,'RECPROP',0.60),
(103,'PRAVALER',0.50),
(104,'CNPq',1.00),
(105,'CONVENIO',0.50),
(106,'FinBank', 0.75),
(99,'Integral',0.00);