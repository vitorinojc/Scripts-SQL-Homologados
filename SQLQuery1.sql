USE BDFmuSegNoite;
GO
DROP VIEW IF EXISTS ViewMediaFinal 
GO
CREATE VIEW ViewMediaFinal AS
SELECT
    A.ra AS [Registro Geral],
    A.nomealuno AS [Nome do Aluno],
    C.nomecurso AS [Nome do Curso],
    D.nomedisciplina AS [Nome da Disciplina],
    (0.40 * B.notan1 + 0.60 * (0.90 * B.notan2 + B.notaaps)) AS [Media final]
FROM
    TSegNoite.ALUNO AS A
INNER JOIN
    TSegNoite.CURSO AS C ON C.codcurso = A.codcurso
INNER JOIN
	TSegNoite.BOLETIM AS B ON A.ra = B.ra
INNER JOIN
    TSegNoite.DISCIPLINA AS D ON D.coddisciplina = B.coddisciplina
WHERE
    C.codcurso = 120 AND
    (0.40 * B.notan1 + 0.60 * (0.90 * B.notan2 + B.notaaps)) = (
        SELECT AVG(0.40 * B.notan1 + 0.60 * (0.90 * B.notan2 + B.notaaps))
        FROM TSegNoite.BOLETIM AS B
    );