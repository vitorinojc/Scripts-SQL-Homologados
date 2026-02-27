CREATE PROCEDURE CalcularSoma
    @v1 INT,
    @v2 INT,
    @resultado INT OUTPUT
AS
BEGIN
    SET @resultado = @v1 + @v2
END