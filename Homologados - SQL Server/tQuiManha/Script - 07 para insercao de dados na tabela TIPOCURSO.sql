/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala,
   na tabela TIPOCURSO 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
-- Abertura do banco de dado
USE BDFmuQuiManha;
--
INSERT INTO tQuiManha.TIPOCURSO (ccodtipocurso, tipocurso)
VALUES 
(1,'Bacharelado'),
(2,'Licenciatura'),
(3,'Técnico'),
(4,'Tecnológico'),
(5,'Especialização'),
(6,'Master Business Administration'),
(7,'Mestrado'),
(8,'Doutorado'),
(9,'Pós-doutorado'),
(10,'Extensão Universitária');