USE BDFmuQuaNoite;
GO
SELECT
    P.codprofessor 	[Código do Professor],
    P.nomeprof 		[Nome do Professor],
    P.titulacao 	[Titulacao do Professor],
    D.coddepto 		[Código do Departamento],
    D.nomedepto 	[Nome do Departamento],
    C.nomecurso AS 	[Nome do Curso]
FROM 	tQuaNoite.PROFESSOR 	P
  LEFT JOIN 
		tQuaNoite.DEPARTAMENTO 	D ON P.coddepto = D.coddepto
  LEFT JOIN 
		tQuaNoite.GRADE 		G ON P.codprofessor = G.codcoordenador
  LEFT JOIN 
		tQuaNoite.CURSO 		C ON G.codcurso = C.codcurso
WHERE C.codcurso IS NOT NULL
ORDER BY
    D.nomedepto ASC, P.nomeprof ASC;