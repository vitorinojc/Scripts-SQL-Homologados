-- Criação da Container Database (CDB)
CREATE DATABASE orclcdb
   USER SYS IDENTIFIED BY "Vitorino@4591"
   USER SYSTEM IDENTIFIED BY "Vitorino@4591"
   LOGFILE
       GROUP 1 ('C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/redo01.log') SIZE 50M,
       GROUP 2 ('C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/redo02.log') SIZE 50M,
       GROUP 3 ('C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/redo03.log') SIZE 50M
   MAXLOGFILES 5
   MAXLOGMEMBERS 5
   MAXLOGHISTORY 292
   MAXDATAFILES 100
   CHARACTER SET AL32UTF8
   NATIONAL CHARACTER SET AL16UTF16
   EXTENT MANAGEMENT LOCAL
   DATAFILE 'C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/system01.dbf' SIZE 700M REUSE
   SYSAUX DATAFILE 'C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/sysaux01.dbf' SIZE 550M REUSE
   DEFAULT TABLESPACE users
      DATAFILE 'C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/users01.dbf'
      SIZE 500M REUSE AUTOEXTEND ON MAXSIZE UNLIMITED
   DEFAULT TEMPORARY TABLESPACE temp
      TEMPFILE 'C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/temp01.dbf'
      SIZE 20M REUSE
   UNDO TABLESPACE undo
      DATAFILE 'C:/app/Vitorino/Oracle/21c/oradata/XE/orclcdb/undo01.dbf'
      SIZE 200M REUSE AUTOEXTEND ON MAXSIZE UNLIMITED
   ENABLE PLUGGABLE DATABASE;
