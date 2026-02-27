CREATE TABLE grp01.HISTORICO0220
(	ra              char(07) 		not null,
	nomealuno 		varchar (70) 	not null,
	nomedisciplina 	varchar(70) 	not null,
	mediabimestral 	decimal(5,2) 	not null, );
INSERT INTO grp01.HISTORICO0220 (ra, nomealuno, nomedisciplina, mediabimestral)
SELECT 		A.ra, A.nomealuno, D.nomedisciplina, (0.30*B.notaavcont + 0.70*B.notaprvreg)
FROM 		grp01.ALUNO A, grp01.BOLETIM B, grp01.CURSO C, grp01.DISCIPLINA D
WHERE 		(B.ra = A.ra)  AND (B.coddisciplina = D.coddisciplina) AND (A.codcurso = C.codcurso)  AND A.codcurso =‘120’
ORDER BY 	D.nomedisciplina;