CREATE VIEW tSegNoite.v_alunos_media AS
SELECT
  A.ra AS "REGISTRO ACADEMICO",
  A.nomealuno AS "NOME DO ALUNO",
  C.nomecurso AS "NOME DO CURSO",
  D.nomedisciplina AS "NOME DA DISCIPLINA",
  (0.40*B.notan1+0.60*(0.90*B.notan2+B.notaaps)) AS "MEDIA FINAL"
FROM	tSegNoite.ALUNO A
  JOIN	tSegNoite.CURSO 		C ON A.codcurso = C.codcurso
  JOIN	tSegNoite.DISCIPLINA 	D ON C.codcurso = D.codcurso
  JOIN	tSegNoite.BOLETIM 		B ON A.ra = B.ra 
  				 AND C.codcurso = B.codcurso
  				 AND D.coddisciplina = B.coddisciplina
WHERE C.codcurso = 121
  AND (0.40*B.notan1+0.60*(0.90*B.notan2+B.notaaps)) >= 
  	(SELECT
	      AVG(0.40*B.notan1+0.60*(0.90*B.notan2+B.notaaps))
	 FROM tSegNoite.BOLETIM B
	);