USE [Nome do Banco de Dados];
GO
SELECT 	P.codprojeto 	[Código do Projeto],
		P.nomeprojeto 	Nome do Projeto],
		R.numerorecurso [Numero do Recurso],
		R.nomerecurso	[Nome do Recurso] 
FROM 		[Schema].PROJETO 	 AS P
LEFT JOIN 	[Schema].RECURSOPROJ AS	RP 	ON P.codprojeto = RP.codprojeto
LEFT JOIN 	[Schema].RECURSO 	 AS R 	ON RP.numerorecurso = R.numerorecurso
WHERE R.numerorecurso IS NULL;


