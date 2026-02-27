@echo off
setlocal enabledelayedexpansion

REM Conectar ao banco
db2 connect to DB2TESTE user VITORINO using Vai@cassarFro2025

REM Gerar lista de tabelas com integridade pendente
db2 -x "SELECT TRIM(TABSCHEMA) || '.' || TRIM(TABNAME) FROM SYSCAT.TABLES WHERE STATUS <> 'N'" > tabelas_pendentes.txt

echo Verificando integridade...

for /f "tokens=*" %%i in (tabelas_pendentes.txt) do (
    echo Corrigindo integridade: %%i
    db2 "SET INTEGRITY FOR %%i IMMEDIATE CHECKED"
)

REM Gerar comandos REORG
db2 -x "SELECT 'REORG TABLE ' || TRIM(TABSCHEMA) || '.' || TRIM(TABNAME) || ';' FROM SYSCAT.TABLES WHERE TYPE = 'T' AND TABSCHEMA NOT LIKE 'SYS%'" > db2_reorg.sql
db2 -td; -vf db2_reorg.sql

REM Gerar comandos RUNSTATS
db2 -x "SELECT 'RUNSTATS ON TABLE ' || TRIM(TABSCHEMA) || '.' || TRIM(TABNAME) || ' AND INDEXES ALL;' FROM SYSCAT.TABLES WHERE TYPE = 'T' AND TABSCHEMA NOT LIKE 'SYS%'" > db2_runstats.sql
db2 -td; -vf db2_runstats.sql

echo Manutenção concluída com sucesso!
pause
