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
    Data: Segundo Semestre 2021
--*/
USE BancoDadosFMU20212;
-- Slide 122: Alterando o tipo de dados de char(03)para int. Lembrar que os tipos de dados ideais para PK e FK é INTEGER
--            Um tipo de dados inteiro ocupa 4 bytes e um char(03) ocupa exatamente 3 bytes.
ALTER TABLE grp01.GRADE CHANGE codcurso codcurso int not null;
/*                          ou
ALTER TABLE grp01.GRADE MODIFY codcurso int not null;
*/
-- Slide 123: Alterando o tipo de dados de decimal(5,2)para int. 
--            Um tipo de dados inteiro ocupa 4 bytes e um decimal(5,2) ocupa exatamente 5 bytes.
ALTER TABLE grp01.CURSO MODIFY notareconhecimento int not null;
-- Slide 124: Alterando o tamanho de uma coluna tipo varchar de 50 para 60
--            Um tipo varchar(n) tem tamanho de n+2 bytes.
ALTER TABLE grp01.CURSO MODIFY nomecurso varchar(60) not null;
-- Slide 125: Alterando o tamanho de uma coluna tipo varchar de 50 para 74
--            Um tipo varchar(n) tem tamanho de n+2 bytes.
ALTER TABLE grp01.DISCIPLINA MODIFY nomedisciplina varchar(74) not null;
-- Slide 127: Alterando o nome da coluna notareconhecimento para notarec
--            No SQL Server não é possível alterar o nome da coluna utilizando a instrução ALTER.
--            Ou se utiliza a estragégia de DRO(AR) uma coluna e criar outra com o nome desejado
--            Ou se aplica a Stored Procedure [sp_RENAME]
ALTER TABLE grp01.CURSO CHANGE notareconhecimento notarec smallint not null;
-- Slide 129: Alterando o nome da coluna notareconhecimento para notarec
--            No SQL Server não é possível alterar o nome da coluna utilizando a instrução ALTER.
--            Ou se utiliza a estragégia de DRO(AR) uma coluna e criar outra com o nome desejado
--            Ou se aplica a Stored Procedure [sp_RENAME]
ALTER TABLE grp01.MATRICULA CHANGE acrondisciplina sigladisciplina smallint not null;
-- Slide 130: Acrescentar uma nova coluna em uma tabela.
--
ALTER TABLE grp01.GENERO ADD COLUMN descricao varchar(200) not null AFTER genero;
--Slide 131   Redefinir uma chave primária na tabela BOLETIM
--
ALTER TABLE grp01.BOLETIM DROP PRIMARY KEY;
ALTER TABLE grp01.BOLETIM ADD  PRIMARY KEY PK_ALUNO_chavematricula(chavematricula);
--          Redefinir tamanho da coluna codturma para varchar
ALTER TABLE grp01.MATRICULA MODIFY codturma varchar(08) not null;
--          Redefinir tamanho da coluna codturma para varchar
ALTER TABLE grp01.GRADE MODIFY chavematricula varchar(16) not null;