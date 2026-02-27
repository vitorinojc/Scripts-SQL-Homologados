@echo off
REM Por default o IBM DB2 opera no modo instância que é o nível mais alto , onde você
REM gerencia os "containers" físicos, ou seja, os próprios bancos de dados.
REM Comandos como CREATE DATABASE e START DATABASE MANAGER são executados aqui.
REM Eles exigem um nível de privilégio administrativo no sistema operacional
REM (como SYSADM ou SYSCTRL) e são executados a partir do DB2 Command Line Processor
REM (CLP), que é uma ferramenta do sistema.
REM Este é o motivo que utilizaremos o modo CLP para criar um database e demais elementos
echo ===========================================
echo   INÍCIO DA CRIAÇÃO DO BANCO DE DADOS DB2
echo ===========================================

REM Criar o banco de dados
echo [1/9] Criando o banco de dados
REM Atente que no DB2 o nome do database é limitado a 8 caracteres
db2 CREATE DATABASE DBTESTE AUTOMATIC STORAGE YES USING CODESET UTF-8 TERRITORY BR COLLATE USING SYSTEM PAGESIZE 8192

REM Conectar ao banco
echo [2/9] Conectando ao database criado acima
db2 CONNECT TO DBTESTE

REM Criar bufferpool
REM bufferpool é uma área de memória alocada pelo gerenciador de banco de dados para
REM armazenar temporariamente páginas de dados e índices que são lidos do disco.
REM Ele funciona como um cache inteligente, essencial para o desempenho do banco.
echo [3/9] Criando bufferpool BP8K...
db2 CREATE BUFFERPOOL BP8K SIZE 10000 PAGESIZE 8192

REM Criar tablespaces
echo [4/9] Criando tablespaces...
db2 CREATE REGULAR TABLESPACE TS_USUARIO PAGESIZE 8192 MANAGED BY AUTOMATIC STORAGE EXTENTSIZE 32 BUFFERPOOL BP8K
db2 CREATE REGULAR TABLESPACE TS_INDICES PAGESIZE 8192 MANAGED BY AUTOMATIC STORAGE EXTENTSIZE 32 BUFFERPOOL BP8K
db2 CREATE LARGE    TABLESPACE TS_LOBS PAGESIZE 16384 MANAGED BY AUTOMATIC STORAGE EXTENTSIZE 32 BUFFERPOOL BP8K
db2 CREATE USER TEMPORARY TABLESPACE TS_TEMP_USUARIO PAGESIZE 8192 MANAGED BY AUTOMATIC STORAGE EXTENTSIZE 32 BUFFERPOOL BP8K

REM Configurar parâmetros de log e manutenção
echo [5/9] Configurando parâmetros do banco de dados...
db2 UPDATE DB CFG FOR DBTESTE USING LOGFILSIZ 8192
db2 UPDATE DB CFG FOR DBTESTE USING LOGPRIMARY 15
db2 UPDATE DB CFG FOR DBTESTE USING LOGSECOND 10
db2 UPDATE DB CFG FOR DBTESTE USING LOGARCHMETH1 DISK:/db2logs/DBTESTE/archived
db2 UPDATE DB CFG FOR DBTESTE USING LOCKTIMEOUT 30
db2 UPDATE DB CFG FOR DBTESTE USING AUTO_MAINT ON
db2 UPDATE DB CFG FOR DBTESTE USING AUTO_TBL_MAINT ON

REM Criar schema
echo [6/9] Criando schema AulaDB com autorização Vitorino...
echo ===========================================
echo Um SCHEMA é um componente da estrutura de armazenamento de qualquer DATABASE
echo Ele tem dois principais objetivos:
echo 1)Organizar de forma lógica e estruturada os objetos de dados de um DATABASE
echo 2)Acrescentar uma camada a mais de segurança no DATABASE
echo ============================================
db2 CREATE SCHEMA AulaDB AUTHORIZATION Vitorino

REM Finalizar conexão
echo [7/9] Encerrando conexão...
db2 CONNECT RESET

echo [8/9] Banco de dados DBTESTE criado com sucesso!

echo ===========================================
echo           FIM DO SCRIPT DE CRIAÇÃO
echo ===========================================
pause