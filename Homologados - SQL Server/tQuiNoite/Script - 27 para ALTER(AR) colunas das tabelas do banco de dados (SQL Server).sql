/* FMU - Faculdades Metropolitanas Unidas
   Cursos	     : CST em Análise e Desenvolvimento de Sistemas
                   CST em Sistemas para Internet
			       BEL em Sistemas de Informação
			       BEL em Ciência da Computação
			       CST em BIG DATA
    Disciplina   : Banco de Dados
    Objetivo	 : ALTER(AR) colunas das tabelas do Banco de dados.
	Justificativa: Haverá situações onde após a criação da tabelas onde o DBA ou desenvolvedores precisarão alterar
	               nome das colunas; tipo de dados das colunas; dimensão das colunas e redefinição de chaves primárias
				   e chaves estrangeiras.
				   Embora a regra 9. Regra da independência dos dados lógicos(Doze REgras de Codd) declare que:
				   "Usuários podem alterar o esquema do banco de dados sem precisar recriá-lo ou recriar os aplicativos
 				    criados nele" é necessário aplicar estas alterações com muito cuidado, baseado na documentação do 
					projeto do banco de dados, sob pena de impactar o funcionamento das aplicações.
    Data: Segundo Semestre 2023
--*/
USE BDFmuQuiNoite;
GO
-- Slide 122: Alterando o tipo de dados de char(03)para int. Lembrar que os tipos de
-- dados ideais para PK e FK é INTEGER
-- Um tipo de dados inteiro ocupa 4 bytes e um char(03) ocupa exatamente 3 bytes.
ALTER TABLE tQuiNoite.GRADE ALTER COLUMN codcurso int not null;
-- Slide 123: Alterando o tipo de dados de decimal(5,2)para int. 
-- Um tipo de dados inteiro ocupa 4 bytes e um decimal(5,2) ocupa exatamente 5 bytes.
ALTER TABLE tQuiNoite.CURSO ALTER COLUMN notareconhecimento int not null;
-- Slide 124: Alterando o tamanho de uma coluna tipo varchar de 50 para 60
-- Um tipo varchar(n) tem tamanho de n+2 bytes.
ALTER TABLE tQuiNoite.CURSO ALTER COLUMN nomecurso varchar(60) not null;
-- Slide 126: Alterando o nome da coluna notareconhecimento para notarec
-- No SQL Server no é possível alterar o nome da coluna utilizando a instrução ALTER.
-- Ou se utiliza a estragégia de DRO(AR) uma coluna e criar outra com o nome desejado,
-- com a inconveniëncia de acrescentar a nova coluna no final o que causará problema
-- na instrução INSERT.
-- Assim sendo, vamos utilizar a Stored Procedure [sp_rename]
-- Sintaxe: EXEC sp_rename 'SchemaName.TableName.ColunaOriginal', 'NovoNomeColuna', 'COLUMN'
EXEC sp_rename 'tQuiNoite.CURSO.notareconhecimento', 'notarec', 'COLUMN';
-- Após alteração do nome, redefine-se o tipo de dados da coluna
ALTER TABLE tQuiNoite.CURSO ALTER COLUMN notarec smallint not null;
-- Slide 125: Alterando o tamanho de uma coluna tipo varchar de 50 para 74
-- Um tipo varchar(n) tem tamanho de n+2 bytes.
ALTER TABLE tQuiNoite.DISCIPLINA ALTER COLUMN nomedisciplina varchar(74) not null;
-- Slide 128: Alterando o nome da coluna acrondisciplina para sigladisciplina
-- No SQL Server no é possível alterar o nome da coluna utilizando a instrução ALTER.
-- Ou se utiliza a estragégia de DRO(AR) uma coluna e criar outra com o nome desejado,
-- com a inconveniëncia de acrescentar a nova coluna no final o que causará problema
-- na instrução INSERT.
-- Assim sendo, vamos utilizar a Stored Procedure [sp_rename]
-- Sintaxe: EXEC sp_rename 'SchemaName.TableName.ColunaOriginal', 'NovoNomeColuna',
-- 'COLUMN'
EXEC sp_rename 'tQuiNoite.MATRICULA.acrondisciplina', 'sigladisciplina', 'COLUMN';
-- Após alteração do nome, redefine-se o tipo de dados da coluna
ALTER TABLE tQuiNoite.MATRICULA ALTER COLUMN sigladisciplina varchar(17) not null;
-- Slide 130: Acrescentar uma nova coluna à tabela GENERO.
 --
ALTER TABLE tQuiNoite.GENERO ADD descricao varchar(200) not null;
--Slide 131   Redefinir uma chave primária na tabela BOLETIM
--Aqui precisamos EXCLUIR a variável que representa a chave primária, neste caso PK_BOLETIM_codmatricula
ALTER TABLE tQuiNoite.BOLETIM DROP CONSTRAINT  PK_BOLETIM_codmatricula;
-- Recriar a variável considerando a nova chave primária que agora é chavematricula
ALTER TABLE tQuiNoite.BOLETIM ADD  CONSTRAINT  PK_BOLETIM_chavematricula PRIMARY KEY (chavematricula);
-- Alternar o nome da coluna sexo da tabela ALUNO para codgenero
EXEC sp_rename 'tQuiNoite.ALUNO.sexo', 'codgenero', 'COLUMN';
--          Alteranar o nome da coluna idade da tabela ALUNO para datnasc
EXEC sp_rename 'tQuiNoite.ALUNO.idade', 'datnasc', 'COLUMN';
-- Alterando o tipo de dados da coluna datnasc da tabela ALUNO para date
-- Considerando que o tipo de dado original é smallint que por sua vez é incompatível com DATE
--          Vamos alterar o smallint para varchar(10) e depois para date.
ALTER TABLE tQuiNoite.ALUNO ALTER COLUMN datnasc varchar(10) not null;
ALTER TABLE tQuiNoite.ALUNO ALTER COLUMN datnasc date        not null;
/*          Alterando o nome e demais características da coluna "estadocivil" para que 
            seja possível estabelecer o relacionamento com a tabela ESTADOCIVIL.
*/
--          Alterando o nome
EXEC sp_rename 'tQuiNoite.ALUNO.estadocivil', 'codecivil', 'COLUMN';
/*          Alterando o tipo de dados (dominio) de char para int, lembrando que
            via de regra, o dominio de uma PK ou FK deve ser int.
*/    
ALTER TABLE tQuiNoite.ALUNO ADD codecivil int not null;
/*          Mudando o status da coluna codecivil da tabela ALUNO, para FK */
ALTER TABLE tQuiNoite.ALUNO ADD CONSTRAINT FK_ALUNO_codecivil FOREIGN KEY (codecivil) REFERENCES tQuiNoite.ESTADOCIVIL (codecivil);   
/*          Alterando as características (dominio) da coluna "codecivil" na tabela ESTADOCIVIL 
            para que seja possível estabelecer o relacionamento com a tabela ALUNO.
			Note que no script original o dominio desta coluna era smallint, enquanto 
			que o dominio na FK da tabela ALUNO é int. Esta diferença de dominio ocasionará
            erro ao estabelecer o relacionamento.
            Para tanto, primeiro cancelaremos o status de PK da coluna e depois o tipo 
			de dados e na sequência restabeleceremos o status de PK. 			
*/
ALTER TABLE tQuiNoite.ESTADOCIVIL ALTER COLUMN codecivil int not null;
-- Na próxima linha alteramos o status da coluna codecivil para PK
ALTER TABLE tQuiNoite.ESTADOCIVIL ADD  CONSTRAINT  PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil);
/* Este grupo de código resolve o problema da não existência do coluna siglafaculdade.
   Como o SQL Server não permite inserir uma nova coluna em uma posição específica, sempre colocando uma nova coluna ao final do rol de colunas
   este código verifica de determinada tabela existe, se existir o código
   dropa a tabela e a recria com as colunas na posição desejada.
*/
IF EXISTS 	(	SELECT * 
				FROM sys.objects 
				WHERE object_id = OBJECT_ID(N'[tQuiNoite].[FACULDADE]') 
				AND type in (N'U')
			)
/* 	sys.objects é uma view do catálogo no SQL Server. Ela contém uma
	linha para cada objeto com escopo de esquema definido pelo usuário 
	que é criado em um banco de dados. Isso inclui tabelas, funções, gatilhos e outros objetos.
	object_id (grafada em minuscula) é uma coluna da view sys.objects
    OBJECT_ID é uma função do T-SQL que identifica se objetos de dados
	como tabela, views, indices existe
	type é uma outra coluna da view sys.objects. onde:
	'U' é um object type que faz referencia a uma TABELA,
  	'V' é um object type que faz referencia a uma View,ele
	'P' é um object type que faz referencia a "store procedure", etc..
	Neste exemplo a função está verificando de a tabela FACULDADE existe. Se a tabela existir
	ela será DROP(ada), caso contrário o controle é passado para a linha 117
*/
DROP TABLE [tQuiNoite].[FACULDADE]
GO
CREATE TABLE [tQuiNoite].[FACULDADE]
(
	codfaculdade	int			not null,
	siglafaculdade char(03) 	not null,
	nomefaculdade	varchar(50)	not null,
	codunidade	int 			not null,
	endereco 	varchar(60)		not null,
	CONSTRAINT PK_FACULDADE_codfaculdade PRIMARY KEY (codfaculdade)
);
/*  Alterar o tamanho da coluna nomefaculdade para 70*/
/*  Alterar o nome de uma tabela no SQL Server
    No SQL server não existem uma combinação das instruções ALTER TABLE
	para alterar o nome de uma tabela.
	Fazemos isto, utilizando a stored procedure 'sp_rename'. vide Sintaxe
	a seguir: EXEC sp_rename 'NomeAntigoDaTabela', 'NovoNomeDaTabela';
*/
EXEC sp_rename 'tQuiNoite.PAGAMENTO','VALORHORAAULA';
/* A tabela REGIMETRABALHO não tem vinculo com nenhuma tabela do esquema
   logo precisamos estabelecer o vinculo com a tabela PROFESSOR, para que 
   possamos calcular o recebimento mensal de um professor*/
   	ALTER TABLE tQuiNoite.PROFESSOR ADD codregime int not null;   
	ALTER TABLE tQuiNoite.PROFESSOR ADD CONSTRAINT	FK_PROFESSOR_codregime	FOREIGN KEY (codregime) REFERENCES tQuiNoite.REGIMETRABALHO (codregime)


