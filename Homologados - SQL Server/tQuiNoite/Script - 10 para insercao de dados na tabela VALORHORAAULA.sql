/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala,
   na tabela VALORHORAAULA 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
-- Abertura do banco de dado
USE BDFmuQuiNoite;
--
INSERT INTO tQuiNoite.VALORHORAAULA (codpagamento,codtipocurso,codtitulacao, valorhoraaula )
VALUES 
(
(11,1,1, 45.00 ),
(12,1,2, 45.00 ),
(13,1,3, 72.00 ),
(14,1,4, 90.00 ),
(15,1,5, 100.00 ),
(21,2,1, 45.00 ),
(22,2,2, 45.00 ),
(23,2,3, 72.00 ),
(24,2,4, 90.00 ),
(25,2,5, 100.00 ),
(31,3,1, 32.00 ),
(32,3,2, 32.00 ),
(33,3,3, 37.00 ),
(34,3,4, 40.00 ),
(35,3,5, 40.00 ),
(41,4,1, 45.00 ),
(42,4,2, 45.00 ),
(43,4,3, 72.00 ),
(44,4,4, 90.00 ),
(45,4,5, 100.00 ),
(53,5,3, 80.00 ),
(54,5,4, 95.00 ),
(55,5,5, 120.00 ),
(63,6,3, 80.00 ),
(64,6,4, 95.00 ),
(65,6,5, 120.00 ),
(74,7,4, 150.00 ),
(75,7,5, 175.00 ),
(84,8,4, 150.00 ),
(85,8,5, 175.00 ),
(94,9,4, 150.00 ),
(95,9,5, 175.00 ),
(101,10,1, 100.00 ),
(102,10,2, 100.00 ),
(103,10,3, 100.00 ),
(104,10,4, 100.00 ),
(105,10,5, 100.00 );
