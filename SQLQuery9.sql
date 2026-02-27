USE BDFmuQuaNoite;
GO

DROP PROCEDURE IF EXISTS tQuaNoite_AlteracaoNotas
GO

CREATE PROCEDURE tQuaNoite.SP_AlteracaoNotas(@ra CHAR, @coddisciplina INT, @notan1 FLOAT, @notann2 FLOAT, @notaaps FLOAT)

AS
UPDATE BOLETIM
SET notan1 = @notan1
notan2 = @notan2
notaaps = @notaaps

WHERE ra = @ra AND coddisciplina = @coddisciplina;
END;
