/* 
==================================================================================
    SCRIPT                 : creation_script.sql
    AUTOR                  : [Seu Nome Aqui]
    DATA DE CRIAÇÃO        : [Data de Criação Aqui]
    ÚLTIMA ALTERAÇÃO       : 2025-05-13

    OBJETIVO:
    -----------
    Este script cria um Database no IBM DB2, incluindo configuração de tablespaces, 
    logs, bufferpools e parâmetros básicos de desempenho para um ambiente com 
    aproximadamente 20 tabelas e 700 mil registros.

    Todas as ações devem ser transacionais. Se ocorrer algum erro, as operações 
    devem ser revertidas com ROLLBACK; caso contrário, COMMIT será acionado ao final.

    SGBD E VERSÃO:
    ---------------
    Banco de Dados: IBM-DB2 
    Versão: 12.1.1

    SISTEMA OPERACIONAL COMPATÍVEL:
    --------------------------------
    - Windows 10/11
    - Windows Server 2016/2019/2022
    - Linux (RHEL, Oracle Linux, Ubuntu, SUSE)

    HARDWARE SUGERIDO:
    --------------------
    - Processador: Intel Xeon / AMD EPYC
    - Arquitetura: x86_64
    - Núcleos (cores): 8 ou mais
    - Threads: 16 ou mais (com hyper-threading)
    - Memória RAM: 32 GB ou mais
    - Armazenamento: SSD com IOPS alto (preferencialmente NVMe)

    RECURSOS NECESSÁRIOS:
    ----------------------
    - Permissão SYSADM ou SYSCTRL
    - Permissão para criar arquivos e diretórios no sistema
    - Acesso ao DB2 Command Line Processor (CLP)

==================================================================================
*/

-- Criação do banco de dados com parâmetros essenciais de performance e localização
CREATE DATABASE DBTESTE
    AUTOMATIC STORAGE YES                         -- Permite ao DB2 gerenciar arquivos de armazenamento
    USING CODESET UTF-8 TERRITORY BR              -- Codificação UTF-8 com formatação brasileira (datas, moedas)
    COLLATE USING SYSTEM                          -- Colação conforme o sistema operacional
    PAGESIZE 8192;                                -- Tamanho de página em 8KB (ótimo para joins, índices e LOBs)

-- Conectando-se ao banco criado
CONNECT TO DBTESTE;

-- Criação de um bufferpool de 8KB, com tamanho ajustável conforme a memória disponível
CREATE BUFFERPOOL BP8K
    SIZE 10000                                    -- Tamanho inicial em páginas (8 KB * 10000 = ~80 MB)
    PAGESIZE 8192;

-- Tablespace principal para dados dos usuários
CREATE REGULAR TABLESPACE TS_USUARIO
    PAGESIZE 8192
    MANAGED BY AUTOMATIC STORAGE
    EXTENTSIZE 32                                 -- Número de páginas por extent (impacta no I/O)
    BUFFERPOOL BP8K;

-- Tablespace separada para índices (melhora performance em consultas grandes)
CREATE REGULAR TABLESPACE TS_INDICES
    PAGESIZE 8192
    MANAGED BY AUTOMATIC STORAGE
    EXTENTSIZE 32
    BUFFERPOOL BP8K;

-- Tablespace para grandes objetos (LOBs), como imagens ou textos grandes
CREATE LARGE TABLESPACE TS_LOBS
    PAGESIZE 16384
    MANAGED BY AUTOMATIC STORAGE
    EXTENTSIZE 32
    BUFFERPOOL BP8K;

-- Ajustes de configuração para logs (essencial para suportar grandes volumes e transações longas)
UPDATE DB CFG FOR DBTESTE USING LOGFILSIZ 8192;            -- Cada log = 8 MB (se página = 4KB)
UPDATE DB CFG FOR DBTESTE USING LOGPRIMARY 15;             -- 15 arquivos de log primários
UPDATE DB CFG FOR DBTESTE USING LOGSECOND 10;              -- 10 arquivos de log secundários
UPDATE DB CFG FOR DBTESTE USING LOGARCHMETH1 DISK:/db2logs/DBTESTE/archived;

-- Outras configurações de estabilidade
UPDATE DB CFG FOR DBTESTE USING LOCKTIMEOUT 30;            -- Espera máxima por lock: 30 segundos
UPDATE DB CFG FOR DBTESTE USING AUTO_MAINT ON;
UPDATE DB CFG FOR DBTESTE USING AUTO_TBL_MAINT ON;

-- Reiniciar conexão para garantir uso de parâmetros atualizados
CONNECT RESET;
CONNECT TO DBTESTE;

-- Criação do schema do banco de Dados
CREATE SCHEMA AulaDB AUTHORIZATION Vitorino;

-- Finalização da transação
COMMIT;

-- Encerramento da sessão
CONNECT RESET;