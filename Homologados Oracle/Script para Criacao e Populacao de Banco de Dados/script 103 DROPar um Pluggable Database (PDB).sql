/* 
==================================================================================
    SCRIPT NAME		: Script - 103 DROPar um Pluggable Database (PDB).sql
    AUTOR			: [Seu Nome]
    DATA DE CRIAÇÃO	: 21/03/2025
    ÚLTIMA ALTERAÇÃO: 21/03/2025
    
    OBJETIVO:
    -----------
    Este script remove um Pluggable Database (PDB) de um Container Database (CDB),
    garantindo a remoção completa do PDB e de seus arquivos físicos.

    SGBD E VERSÃO:
    --------------
    - Banco de Dados: Oracle Database (Multitenant)
    - Versão: 21c XE (ou superior)

    SISTEMA OPERACIONAL COMPATÍVEL:
    --------------------------------
    - Windows Server 2016/2019/2022, Windows 10/11 (64-bit)
    - Linux (RHEL 8+, Oracle Linux 8+, Ubuntu 20.04+, SUSE Linux Enterprise 15+)

    PRIVILÉGIOS NECESSÁRIOS:
    ------------------------
    - O usuário que executa o script deve ter os seguintes privilégios:
      * `SYSDBA` ou `SYSOPER` para fechar e dropar o PDB
      * Permissão para excluir arquivos no sistema operacional

    COMO EXECUTAR O SCRIPT:
    -----------------------
    SQL*Plus:
      sqlplus / as sysdba @drop_pdb.sql

    SQL Developer:
      1. Conectar-se como `SYSDBA`
      2. Executar o script dentro do ambiente do SQL Developer

==================================================================================
*/

	-- ==============================
	-- PASSO 1: ALTERAR PARA O CONTAINER CDB$ROOT
	-- ==============================
SHOW CON_NAME;
ALTER SESSION SET CONTAINER = CDB$ROOT;

	-- ==============================
	-- PASSO 2: DECLARAR AS VARIÁVEIS
	-- ==============================
DECLARE
    v_pdb_name VARCHAR2(50) := 'MeuPDB';  -- Nome do PDB
    v_ts_name  VARCHAR2(50) := 'TS_' || v_pdb_name || '01';  -- Nome da Tablespace
    v_status   VARCHAR2(20);  -- Status do PDB
BEGIN
    -- ==============================
    -- PASSO 3: VERIFICAR SE O PDB EXISTE
    -- ==============================
    FOR rec IN (
				SELECT PDB_NAME, STATUS 
				FROM DBA_PDBS             -- DBA_PDBS é uma View constante do dicionário
				                          -- de dados
				WHERE PDB_NAME = v_pdb_name
				) 
	LOOP
        DBMS_OUTPUT.PUT_LINE('PDB ' || rec.PDB_NAME || ' encontrado com status ' || rec.STATUS);
    END LOOP;

    -- ==============================
    -- PASSO 4: FECHAR O PDB SE ESTIVER ABERTO
    -- ==============================
    BEGIN
        SELECT OPEN_MODE INTO v_status FROM V$PDBS WHERE NAME = v_pdb_name;

        IF v_status = 'READ WRITE' OR v_status = 'READ ONLY' THEN
            EXECUTE IMMEDIATE 'ALTER PLUGGABLE DATABASE ' || v_pdb_name || ' CLOSE IMMEDIATE';
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('O PDB ' || v_pdb_name || ' não existe ou já foi removido.');
    END;

    -- ==============================
    -- PASSO 5: REMOVER OBJECTOS DO PDB (TABLESPACES E LOGS)
    -- ==============================
    BEGIN
        -- Remover Tablespace associada ao PDB
        FOR rec IN (
					SELECT TABLESPACE_NAME 
                    FROM DBA_TABLESPACES   -- DBA_TABLESPACES é uma View constante no 
					                       -- Dicionário de dados.
                    WHERE TABLESPACE_NAME = v_ts_name
					) 
		LOOP
            EXECUTE IMMEDIATE 'DROP TABLESPACE ' || v_ts_name || ' INCLUDING CONTENTS AND DATAFILES';
        END LOOP;
    END;

    BEGIN
        -- Remover Redo Logs relacionados ao PDB
        FOR rec IN (
					SELECT GROUP# 
					FROM V$LOG   --V$LOG é uma view dinâmica de desempenho
					WHERE GROUP# IN (3, 4, 5, 6)
					) 
		LOOP
            EXECUTE IMMEDIATE 'ALTER DATABASE DROP LOGFILE GROUP ' || rec.GROUP#;
        END LOOP;
    END;

    -- ==============================
    -- PASSO 6: DROPAR O PDB E REMOVER ARQUIVOS
    -- ==============================
    EXECUTE IMMEDIATE 'DROP PLUGGABLE DATABASE ' || v_pdb_name || ' INCLUDING DATAFILES';

    -- ==============================
    -- PASSO 7: VERIFICAR SE O PDB FOI REMOVIDO
    -- ==============================
    FOR rec IN (
				SELECT PDB_NAME 
				FROM DBA_PDBS             -- DBA_PDBS é uma View constante do dicionário
				                          -- de dados
				WHERE PDB_NAME = v_pdb_name
				) 
	LOOP
        DBMS_OUTPUT.PUT_LINE('O PDB ' || rec.PDB_NAME || ' foi removido.');
    END LOOP;

    -- ==============================
    -- PASSO 8: EXCLUIR ARQUIVOS DO PDB NO SISTEMA OPERACIONAL
    -- ==============================
    -- Certifique-se de que deseja executar esses comandos antes de rodá-los ??
    -- Caso necessário, execute manualmente os comandos para excluir os arquivos no sistema operacional
    -- No Windows:
    -- !del /Q "C:\app\Vitorino\Oracle\21c\oradata\XE\&v_pdb_name\*.*"
    -- !rmdir /S /Q "C:\app\Vitorino\Oracle\21c\oradata\XE\&v_pdb_name"
    -- No Linux:
    -- !rm -rf /app/Vitorino/Oracle/21c/oradata/XE/&v_pdb_name/
END;
/