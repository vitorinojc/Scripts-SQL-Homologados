/* FMU - Faculdades Metropolitanas Unidas
-- Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
-- Objetivo	: Resolver um problema de violacao de integridade referencial inserindo uma tupla  na tabela DISCIPLINA 
-- Data: Segundo Semestre 2023
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
USE BDFmuTerNoite;
INSERT INTO tTerNoite.DISCIPLINA (coddisciplina,chavedisciplina,codcurso,coddepto,nomedisciplina,seriecurso)
VALUES 
(9999,'101_092_FA',120,215,'Disciplina fora do catálogo',1);
