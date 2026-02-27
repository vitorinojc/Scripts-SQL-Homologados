/* 
==================================================================================
    SCRIPT			: oracle_database_creation_script.sql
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

SET SERVEROUTPUT ON;

DECLARE
    v_count              NUMBER;
    v_pdb_name           VARCHAR2(30) := 'NOVOPDB';
    v_pdb_admin_user     VARCHAR2(30) := 'pdb_admin';
    v_pdb_admin_password VARCHAR2(30) := 'PdbAdmin@4591';
    v_datafile_path      VARCHAR2(100) := 'C:\APP\VITORINO\ORACLE\21C\ORADATA\XE\' || v_pdb_name || '\';
    v_tablespace_default VARCHAR2(30) := 'TS_NOVOPDB';
    v_tablespace_temp    VARCHAR2(30) := 'TEMP_NOVOPDB';
    v_username           VARCHAR2(30) := 'NovoUsuario';
    v_user_password      VARCHAR2(30) := 'AppUser@4591';
BEGIN
    -- Verifica se o PDB já existe
    SELECT COUNT(*) INTO v_count FROM DBA_PDBS WHERE PDB_NAME = v_pdb_name;

    IF v_count > 0 THEN
        DBMS_OUTPUT.PUT_LINE('O Pluggable Database ' || v_pdb_name || ' já existe. Dropando o PDB e todos os seus objetos...');

        -- Fechar o PDB antes de dropar
        EXECUTE IMMEDIATE 'ALTER PLUGGABLE DATABASE ' || v_pdb_name || ' CLOSE IMMEDIATE';

        -- Dropar o PDB e todos os seus objetos
        EXECUTE IMMEDIATE 'DROP PLUGGABLE DATABASE ' || v_pdb_name || ' INCLUDING DATAFILES';

        DBMS_OUTPUT.PUT_LINE('Pluggable Database ' || v_pdb_name || ' dropado com sucesso.');
    END IF;

    -- Criar o Pluggable Database
    EXECUTE IMMEDIATE '
    CREATE PLUGGABLE DATABASE ' || v_pdb_name || '
    ADMIN USER ' || v_pdb_admin_user || ' IDENTIFIED BY "' || v_pdb_admin_password || '"
    FILE_NAME_CONVERT = (
        ''C:\APP\VITORINO\ORACLE\21C\ORADATA\XE\PDBSEED\'', 
        ''' || v_datafile_path || '''
    )';

    -- Abrir o PDB após a criação
    EXECUTE IMMEDIATE 'ALTER PLUGGABLE DATABASE ' || v_pdb_name || ' OPEN';

    -- Commit a criação do PDB
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Pluggable Database ' || v_pdb_name || ' criado com sucesso.');

    -- Alterar para o PDB criado
    EXECUTE IMMEDIATE 'ALTER SESSION SET CONTAINER = ' || v_pdb_name;

    -- Criar uma tablespace USERS para usuários do PDB
    EXECUTE IMMEDIATE '
    CREATE TABLESPACE USERS 
    DATAFILE ''' || v_datafile_path || 'users01.dbf'' 
    SIZE 100M AUTOEXTEND ON NEXT 50M MAXSIZE UNLIMITED';

    -- Criar uma tablespace default para usuários do PDB
    EXECUTE IMMEDIATE '
    CREATE TABLESPACE ' || v_tablespace_default || ' 
    DATAFILE ''' || v_datafile_path || 'ts_' || v_pdb_name || '.dbf''
    SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 2G 
    EXTENT MANAGEMENT LOCAL SEGMENT SPACE MANAGEMENT AUTO';

    -- Criar a tablespace temporária
    EXECUTE IMMEDIATE '
    CREATE TEMPORARY TABLESPACE ' || v_tablespace_temp || ' 
    TEMPFILE ''' || v_datafile_path || 'temp_' || v_pdb_name || '.dbf''
    SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 2G';

    -- Criar um usuário administrador dentro do PDB
    EXECUTE IMMEDIATE '
    CREATE USER ' || v_username || ' IDENTIFIED BY "' || v_user_password || '"
    DEFAULT TABLESPACE ' || v_tablespace_default || '
    TEMPORARY TABLESPACE ' || v_tablespace_temp || '
    QUOTA UNLIMITED ON ' || v_tablespace_default;

    -- Conceder privilégios ao novo usuário
    EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE, DBA TO ' || v_username;
    EXECUTE IMMEDIATE 'GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE PROCEDURE TO ' || v_username;
    EXECUTE IMMEDIATE 'ALTER USER ' || v_username || ' QUOTA UNLIMITED ON USERS';

    -- Validar se o PDB foi criado corretamente
    FOR rec IN (
				SELECT NAME, OPEN_MODE 
				FROM V$PDBS 
				WHERE NAME = v_pdb_name
				) 
	LOOP
        DBMS_OUTPUT.PUT_LINE('PDB criado: ' || rec.NAME || ', Open Mode: ' || rec.OPEN_MODE);
    END LOOP;

    -- Validar se o usuário foi criado corretamente
    FOR rec IN (
				SELECT USERNAME, ACCOUNT_STATUS 
				FROM DBA_USERS 
				WHERE USERNAME = v_username
				) 
	LOOP
        DBMS_OUTPUT.PUT_LINE('Usuário criado: ' || rec.USERNAME || ', Status: ' || rec.ACCOUNT_STATUS);
    END LOOP;

    -- Commit final após criação de usuários e tablespaces
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Pluggable Database ' || v_pdb_name || ' recriado com sucesso!');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erro na criação do PDB: ' || SQLERRM);
END;
/

/*
Pronto PDB criado, para acessá-lo, basta:
1) Verificar se o PDB está aberto
   SHOW PDBS;
2)Se o NOVOPDB estiver com OPEN, ele já pode ser acessado.
3)Se estiver MOUNTED, abra o PDB com:
  ALTER PLUGGABLE DATABASE NOVOPDB OPEN;
Uma vez que o PDB está aberto, você pode alternar para ele:
4)ALTER SESSION SET CONTAINER=NOVOPDB;
Agora, você está dentro do PDB e pode executar comandos específicos para esse ambiente.
5)Para conferir qual PDB está sendo usado:
  SHOW CON_NAME;
*/