/* utilizar o  comando alter para resolver o problema de posição das colunas unidade e codigo
de turma */
USE BancoDadosFmu2021

/* considerando que o SQL Server não permite a alteração do nome da coluna
   utilizando a cláusula ALTER, vamos utilizar a Stored Procedure sp_rename para
   esta ação */
sp_rename 'grp01.MATRICULA.unidade', 'temp', 'COLUMN';
/* Agora utilizando cláusula ALTER vamos alterar o tipo de dados (dominio) da coluna
   temp*/
ALTER TABLE grp01.MATRICULA ALTER COLUNM temp char(07) not null;
/* Vamos agora utilizar novamente a Stored Procedure para alternar o nome da coluna
   codturna */
sp_rename 'grp01.MATRICULA.codturma', 'unidade', 'COLUMN';
/* Agora utilizando cláusula ALTER vamos alterar o tipo de dados (dominio) da coluna
   unidade*/
ALTER TABLE grp01.MATRICULA ALTER COLUNM unidade varchar(10) not null;
/* Finalizando, vamos alterar o nome da coluna temp para codturma, utilizando agora
   a Stored prodedure */
sp_rename 'grp01.MATRICULA.temp', 'codturma', 'COLUMN';