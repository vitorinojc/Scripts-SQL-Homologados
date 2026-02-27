--NOME: João Gabriel Martiniano Braga
--RA:1346030
--STORED PROCEDURE DA ATIVIDADE PARA N2

USE BDFmuQuaNoite;
GO
CREATE PROCEDURE tQuaNoite.uSP_inserir
@codgenero    int,
@genero       varchar(15),
@descricao    varchar(100)
AS
INSERT INTO tQuaNoite.GENERO(codgenero,genero,descricao)
VALUES(@codgenero, @genero, @descricao)

EXECUTE tQuaNoite.uSP_inserir   10, 'Feminino', 'Pessoas cis e Trans que se identificam com o genero feminino'