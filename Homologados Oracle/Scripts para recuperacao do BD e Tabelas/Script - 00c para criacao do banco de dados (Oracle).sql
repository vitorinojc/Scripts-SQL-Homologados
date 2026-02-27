/* Nome do Script		 : oracle_database_creation_script.sql
 Autor					 : [Seu Nome Aqui]
 Data de Criação		 : [Data de Criação Aqui]
 Data da Última Alteração: [Data da Última Alteração Aqui]
 Objetivo do Script		 : 
						   Este script cria um Pluggable Database (PDB) em um Container
						   Database (CDB) existente,configura tablespaces adicionais, 
						   adiciona arquivos de redo log e cria um usuário de banco de 
						   dados com os privilégios necessários. 
						   O script é executado dentro do Oracle SQL Developer ou 
						   qualquer outro cliente SQL com acesso ao CDB, facilitando a 
						   gestão de PDBs no Oracle.
 SGBD					 : Oracle Database 12c ou superior (Multitenant Architecture)
 Plataforma Operacional  : Linux/Unix (o caminho dos arquivos pode variar para Windows)
 Processador             : Compatível com plataformas x86_64 e outras suportadas pelo 
                           Oracle
 Observações             : 
						 Certifique-se de que os diretórios especificados nos parâmetros
						 FILE_NAME_CONVERT e PATH_PREFIX existam.
                         Verifique se as permissões de usuário permitem a criação de 
						 PDBs.
                         Execute o script com um usuário que tenha privilégios de 
						 administração suficientes (SYSDBA).
						 
						 Container Database (CDB): É como um "super banco de dados", um
						 contêiner que pode armazenar vários bancos de dados menores 
						 dentro de si. Ele funciona como um ambiente principal que 
						 gerencia recursos compartilhados por todos os bancos de dados 
						 que ele contém.
						 
                         Pluggable Database (PDB): São os bancos de dados individuais 
						 que residem dentro de um CDB. Eles são como "bancos de dados 
						 plugáveis", podendo ser criados, clonados, plugados e desplugados
						 de um CDB de forma rápida e fácil. Para o usuário, um PDB se 
						 apresenta como um banco de dados independente.
*/
-- Início do script
-- Início do script: Criação de um Pluggable Database (PDB) com rollback em caso de erro
WHENEVER SQLERROR EXIT ROLLBACK;

-- Conectar ao CDB raiz
--CONNECT sys@localhost:1521/XE AS SYSDBA;
-- CONNECT / AS SYSDBA;
CONNECT sys/vitorino4591@localhost:1521/XE AS SYSDBA;

-- Garantir que está no CDB raiz
SHOW CON_NAME;
ALTER SESSION SET CONTAINER = CDB$ROOT;

-- Criar o Pluggable Database (PDB)
CREATE PLUGGABLE DATABASE alunopdb 
   ADMIN USER pdbadmin IDENTIFIED BY "turmaBD@4591"
   STORAGE (MAXSIZE 5G)
   DEFAULT TABLESPACE users 
   DATAFILE 'C:/app/Vitorino/product/21c/oradata/XE/alunopdb/alunopdb01.dbf' 
   SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 2G
   PATH_PREFIX = 'C:/app/Vitorino/product/21c/oradata/XE/alunopdb/';

-- Abrir o PDB criado
ALTER PLUGGABLE DATABASE alunopdb OPEN;

-- Salvar o estado do PDB no CDB
ALTER PLUGGABLE DATABASE alunopdb SAVE STATE;

-- Conectar ao PDB para operações subsequentes
ALTER SESSION SET CONTAINER = alunopdb;

-- Criar uma tablespace adicional
CREATE TABLESPACE userdata 
   DATAFILE 'C:/app/Vitorino/product/21c/oradata/XE/alunopdb/alunopdb2024-12-07.dbf' 
   SIZE 200M 
   EXTENT MANAGEMENT LOCAL 
   SEGMENT SPACE MANAGEMENT AUTO;

-- Conectar ao CDB raiz para adicionar redo logs
ALTER SESSION SET CONTAINER = CDB$ROOT;
ALTER DATABASE ADD LOGFILE GROUP 3 
   ('C:/app/Vitorino/product/21c/oradata/XE/alunopdb/redo03.log') SIZE 100M REUSE;
ALTER DATABASE ADD LOGFILE GROUP 4 
   ('C:/app/Vitorino/product/21c/oradata/XE/alunopdb/redo04.log') SIZE 100M REUSE;

-- Voltar para o PDB para criar o usuário
ALTER SESSION SET CONTAINER = alunopdb;

-- Criar um usuário local no PDB
CREATE USER turmaBD IDENTIFIED BY "turmaBD@4591" 
   DEFAULT TABLESPACE userdata 
   TEMPORARY TABLESPACE temp;

-- Conceder privilégios ao usuário
GRANT CONNECT, RESOURCE TO turmaBD;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO turmaBD;

-- Finalizar o script com commit explícito
COMMIT;

-- Fim do script
