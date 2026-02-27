/*
Existem duas opções para fazer a conexao em um PDB antes da criação do objeto.

1) Utilizando o SQLPLUS:
sqlplus [Nome do Usuário]/"senha"@//localhost:1521/[Nome do PDB]
2) Utilizando o Oracle SQL Developer
   Através de uma conexão existente ou após a criação de uma conexão
   Cumprida uma destas duas etapas executar a consulta e executar a instrução DDL
*/

-- Antes de criar objetos, verifique em qual container você está:
   SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS current_container FROM DUAL;
-- Certifique-se de que o resultado seja o nome do PDB que você deseja trabalhar.
-- Se você estiver conectado ao CDB, alterne para o PDB PDB_TESTE antes de criar objetos:
   ALTER SESSION SET CONTAINER = [Nome do PDB];
-- Rode o script para criação dos objetos.
