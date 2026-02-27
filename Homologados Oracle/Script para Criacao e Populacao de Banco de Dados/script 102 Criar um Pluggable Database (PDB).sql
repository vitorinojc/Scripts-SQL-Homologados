/* 
==================================================================================
    SCRIPT:          oracle_database_creation_script.sql
    AUTOR:           [Seu Nome Aqui]
    DATA DE CRIAÇÃO: [Data de Criação Aqui]
    ÚLTIMA ALTERAÇÃO: [Data Atual]

    OBJETIVO:
    -----------
    Este script cria um Pluggable Database (PDB) em um Container Database (CDB),
    configurando tablespaces, logs, usuários e garantindo que o ambiente esteja 
    limpo antes de recriar o PDB.

    SGBD E VERSÃO:
    --------------
    - Banco de Dados: Oracle Database 12c, 18c, 19c, 21c (Multitenant)

    SISTEMA OPERACIONAL COMPATÍVEL:
    --------------------------------
    - Windows 10/11, Windows Server 2016/2019/2022
    - Linux (RHEL, Oracle Linux, Ubuntu, SUSE)

    RECURSOS NECESSÁRIOS:
    ----------------------
    - Privilégios `SYSDBA`
    - Permissão para criar diretórios e arquivos no sistema

==================================================================================
*/

DECLARE
    v_pdb_exists NUMBER;
BEGIN
    -- Verificar se o PDB já existe
    SELECT COUNT(*) INTO v_pdb_exists FROM CDB_PDBS WHERE PDB_NAME = 'PDBTURMANOITE';
    
    IF v_pdb_exists = 0 THEN
        -- ======================================
        -- PASSO 1: CRIAR O PDB COM CAMINHOS CORRETOS
        -- ======================================
        EXECUTE IMMEDIATE q'[
            CREATE PLUGGABLE DATABASE PDBTURMANOITE
            ADMIN USER PDB_ADMIN IDENTIFIED BY "Vitorino@4591"
            ROLES = (DBA)
            FILE_NAME_CONVERT = (
                'C:\app\Vitorino\Oracle\21c\oradata\XE\pdbseed\',
                'C:\app\Vitorino\Oracle\21c\oradata\XE\PDBTURMANOITE\'
            )
            DEFAULT TABLESPACE USERS
            DATAFILE 'C:\app\Vitorino\Oracle\21c\oradata\XE\PDBTURMANOITE\users01.dbf' 
                SIZE 100M REUSE AUTOEXTEND ON
            TEMPFILE REUSE
        ]';

        -- ======================================
        -- PASSO 2: ABRIR O PDB
        -- ======================================
        EXECUTE IMMEDIATE 'ALTER PLUGGABLE DATABASE PDBTURMANOITE OPEN';

        -- ======================================
        -- PASSO 3: ALTERAR CONTEXTO PARA O PDB
        -- ======================================
        EXECUTE IMMEDIATE 'ALTER SESSION SET CONTAINER = PDBTURMANOITE';

        -- ======================================
        -- PASSO 4: CRIAR TABLESPACES NO PDB
        -- ======================================
        BEGIN
            -- Tablespace Temporário
            EXECUTE IMMEDIATE q'[
                CREATE TEMPORARY TABLESPACE TEMP_TS
                TEMPFILE 'C:\app\Vitorino\Oracle\21c\oradata\XE\PDBTURMANOITE\temp_ts.dbf' 
                SIZE 50M REUSE AUTOEXTEND ON
            ]';

            -- Tablespace do Usuário
            EXECUTE IMMEDIATE q'[
                CREATE TABLESPACE USER_TS
                DATAFILE 'C:\app\Vitorino\Oracle\21c\oradata\XE\PDBTURMANOITE\user_ts.dbf' 
                SIZE 200M REUSE AUTOEXTEND ON
                EXTENT MANAGEMENT LOCAL 
                SEGMENT SPACE MANAGEMENT AUTO
            ]';
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Erro ao criar tablespaces: ' || SQLERRM);
                RAISE;
        END;

        -- ======================================
        -- PASSO 5: CRIAR USUÁRIO LOCAL NO PDB
        -- ======================================
        BEGIN
            EXECUTE IMMEDIATE q'[
                CREATE USER APP_USER IDENTIFIED BY "Vitorino@4591"
                DEFAULT TABLESPACE USER_TS
                TEMPORARY TABLESPACE TEMP_TS
                QUOTA UNLIMITED ON USER_TS
            ]';

            EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE TO APP_USER';
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Erro ao criar usuário: ' || SQLERRM);
                RAISE;
        END;

        -- ======================================
        -- PASSO 6: DEFINIR TABLESPACE PADRÃO
        -- ======================================
        EXECUTE IMMEDIATE 'ALTER DATABASE DEFAULT TABLESPACE USER_TS';

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('PDB criado com sucesso!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('PDB já existe!');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERRO CRÍTICO: ' || SQLERRM);
        ROLLBACK;
        -- Forçar fechamento do PDB se criação falhar
        BEGIN
            EXECUTE IMMEDIATE 'ALTER PLUGGABLE DATABASE PDBTURMANOITE CLOSE';
            EXECUTE IMMEDIATE 'DROP PLUGGABLE DATABASE PDBTURMANOITE INCLUDING DATAFILES';
        EXCEPTION
            WHEN OTHERS THEN
                NULL;
        END;
        RAISE;
END;
/