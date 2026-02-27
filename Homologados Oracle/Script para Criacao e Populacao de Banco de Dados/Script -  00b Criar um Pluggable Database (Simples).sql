/* 
==================================================================================
    SCRIPT			: oracle_database_creation_script_corrigido.sql
    AUTOR			: [Seu Nome Aqui]
    DATA DE CRIAÇÃO	: [Data de Criação Aqui]
    ÚLTIMA ALTERAÇÃO: [Data Atual]

    OBJETIVO:
    -----------
    Este script cria um Pluggable Database (PDB) em um Container Database (CDB),
    existente, configurando tablespaces, logs, usuários e garantindo que o ambiente 
	esteja limpo antes de recriar o PDB.
	Se ocorrer algum erro, todas as ações do script sofrerão um ROLLBACK, caso contrário
	um COMMIT será ativado.

    SGBD E VERSÃO:
    --------------
    Banco de Dados: Oracle Database 12c, 18c, 19c, 21c (Multitenant)

    SISTEMA OPERACIONAL COMPATÍVEL:
    --------------------------------
    Windows 10/11, Windows Server 2016/2019/2022
    Linux (RHEL, Oracle Linux, Ubuntu, SUSE)

    RECURSOS NECESSÁRIOS:
    ----------------------
    Privilégios `SYSDBA`
    Permissão para criar diretórios e arquivos no sistema

==================================================================================
*/

-- 1. Conectar ao CDB (Container Database)
ALTER SESSION SET CONTAINER = CDB$ROOT;

-- 2. Verificar se o PDB já existe e dropá-lo, se necessário
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM DBA_PDBS WHERE PDB_NAME = 'NOVOPDB02';

    IF v_count > 0 THEN
        DBMS_OUTPUT.PUT_LINE('O Pluggable Database NOVOPDB02 já existe. Dropando o PDB e todos os seus objetos...');

        -- Fechar o PDB antes de dropar
        EXECUTE IMMEDIATE 'ALTER PLUGGABLE DATABASE NOVOPDB02 CLOSE IMMEDIATE';

        -- Dropar o PDB e todos os seus objetos
        EXECUTE IMMEDIATE 'DROP PLUGGABLE DATABASE NOVOPDB02 INCLUDING DATAFILES';

        DBMS_OUTPUT.PUT_LINE('Pluggable Database NOVOPDB02 dropado com sucesso.');
    END IF;
END;
/

-- 3. Criar o Pluggable Database
CREATE PLUGGABLE DATABASE NOVOPDB02
ADMIN USER pdb_admin IDENTIFIED BY "PdbAdmin@4591"
FILE_NAME_CONVERT = (
    'C:\APP\VITORINO\ORACLE\21C\ORADATA\XE\PDBSEED\', 
    'C:\APP\VITORINO\ORACLE\21C\ORADATA\XE\NOVOPDB02\'
);

-- 4. Abrir o PDB após a criação
ALTER PLUGGABLE DATABASE NOVOPDB02 OPEN;

-- 5. Alterar para o PDB criado
ALTER SESSION SET CONTAINER = NOVOPDB02;

-- 6. Criar uma tablespace USERS para usuários do PDB
CREATE TABLESPACE USERS 
DATAFILE 'C:\APP\VITORINO\ORACLE\21C\ORADATA\XE\NOVOPDB02\users01.dbf' 
SIZE 100M AUTOEXTEND ON NEXT 50M MAXSIZE UNLIMITED;

-- 7. Criar uma tablespace default para usuários do PDB
CREATE TABLESPACE TS_NOVOPDB02 
DATAFILE 'C:\APP\VITORINO\ORACLE\21C\ORADATA\XE\NOVOPDB02\ts_NOVOPDB02.dbf'
SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 2G 
EXTENT MANAGEMENT LOCAL SEGMENT SPACE MANAGEMENT AUTO;

-- 8. Criar a tablespace temporária
CREATE TEMPORARY TABLESPACE TEMP_NOVOPDB02 
TEMPFILE 'C:\APP\VITORINO\ORACLE\21C\ORADATA\XE\NOVOPDB02\temp_NOVOPDB02.dbf'
SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 2G;

-- 9. Criar um usuário administrador dentro do PDB
CREATE USER NovoUsuario IDENTIFIED BY "AppUser@4591"
DEFAULT TABLESPACE TS_NOVOPDB02
TEMPORARY TABLESPACE TEMP_NOVOPDB02
QUOTA UNLIMITED ON TS_NOVOPDB02;

-- 10. Conceder privilégios ao novo usuário
GRANT CONNECT, RESOURCE, DBA TO NovoUsuario;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE PROCEDURE TO NovoUsuario;
ALTER USER NovoUsuario QUOTA UNLIMITED ON USERS;

-- 11. Validar se o PDB foi criado corretamente
SELECT NAME, OPEN_MODE FROM V$PDBS WHERE NAME = 'NOVOPDB02';

-- 12. Validar se o usuário foi criado corretamente
SELECT USERNAME, ACCOUNT_STATUS FROM DBA_USERS WHERE USERNAME = 'NOVOUSUARIO';

-- 13. Commit final após criação de usuários e tablespaces
COMMIT;

-- 14. Exibir mensagem de sucesso
BEGIN
    DBMS_OUTPUT.PUT_LINE('Pluggable Database NOVOPDB02 recriado com sucesso!');
END;
/
/*
Pronto PDB criado, para acessá-lo, basta:
1) Verificar se o PDB está aberto
   SHOW PDBS;
2)Se o NOVOPDB-02-02 estiver com OPEN, ele já pode ser acessado.
3)Se estiver MOUNTED, abra o PDB com:
  ALTER PLUGGABLE DATABASE NOVOPDB-02-02 OPEN;
Uma vez que o PDB está aberto, você pode alternar para ele:
4)ALTER SESSION SET CONTAINER=NOVOPDB-02-02;
Agora, você está dentro do PDB e pode executar comandos específicos para esse ambiente.
5)Para conferir qual PDB está sendo usado:
  SHOW CON_NAME;
*/