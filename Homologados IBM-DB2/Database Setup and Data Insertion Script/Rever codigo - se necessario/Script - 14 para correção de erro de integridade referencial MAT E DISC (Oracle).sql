/* 
-- Cursos	:

-- Objetivo	: Resolver um problema de violacao de integridade referencial inserindo uma
              tupla  na tabela DISCIPLINA 
-- Data: 
-- O INSERT faz parte do roll de instruções SQL/ISO
*/
INSERT INTO NovoUsuario.DISCIPLINA (coddisciplina,chavedisciplina,codcurso,coddepto,nomedisciplina,seriecurso)
VALUES 
(9999,'101_092_FA',120,215,'Disciplina fora do catálogo',1);