/*
 =====================================================================================
 Nome do Script           : db2_Statical.sql
 Autor do Script          : [Seu Nome/Nome da Instituição]
 Data de Criação          : 2025-07-03
 Data da Última Alteração : 2025-07-17
 SGBD                     : IBM DB2
 Versão do SGBD           : DB2 Community Edition (compatível com v11.5 e posteriores)

 Dependências:
 - Sistemas Operacionais  : Linux (RHEL, SLES), Windows Server, AIX
 - Arquitetura de CPU     : x86-64 (Linux/Windows), POWER (AIX)
 - Requisitos mínimos     : 2 CPUs virtuais, 4 GB RAM, 2 GB de disco
 - Privilégios necessários: Conexão ao banco de dados e permissão de SELECT nas tabelas
                            ALUNO, BOLETIM, CURSO, DISCIPLINA

 Objetivo:
 Exibir todas as tabelas acessíveis no schema 'AULADB', juntamente com estatísticas
 como número de linhas, uso de espaço, índices associados e data da coleta de estatísticas.
*/

-- A consulta abaixo retorna informações sobre tabelas e índices do schema 'AULADB'

SELECT
    -- Schema ao qual a tabela pertence
    TAB.TABSCHEMA        AS "Proprietário",

    -- Nome da tabela
    TAB.TABNAME          AS "Nome da Tabela",

    -- Número estimado de linhas na tabela (última coleta de estatísticas)
    TAB.CARD             AS "Numero de Linhas na Tabela",

    -- Páginas utilizadas para armazenar a tabela (equivalente aproximado a blocos)
    TAB.NPAGES           AS "Nr de Páginas utilizada pela tabela",

    -- Data da última atualização de estatísticas
    TAB.STATS_TIME       AS "Data de Atualização",

    -- Nome do índice (caso exista)
    IDX.INDNAME          AS "Nome do Indice",

    -- Indica se o índice é único ('U') ou não ('N')
    IDX.UNIQUERULE       AS "Indice único"
/*  Em IBM DB2, a coluna UNIQUERULE da view do catálogo SYSCAT.INDEXES informa a 
    restrição de unicidade do índice. Os valores possíveis e seus significados são os 
	seguintes:

	'P'	Primary Key	Índice criado automaticamente para uma restrição de chave primária.
	'U'	Unique	Índice criado para uma restrição UNIQUE.
	'D'	Duplicate (não único)	Índice permite valores duplicados.
	NULL	Sem índice associado / erro	Pode indicar:A tabela não possui Indice
*/	
FROM
    SYSCAT.TABLES AS TAB

    -- LEFT JOIN com SYSCAT.INDEXES para obter informações sobre os índices das tabelas
    LEFT JOIN SYSCAT.INDEXES AS IDX
        ON TAB.TABSCHEMA = IDX.TABSCHEMA
       AND TAB.TABNAME = IDX.TABNAME

WHERE
    -- Filtra para mostrar apenas tabelas do schema desejado (ex: 'AULADB')
    TAB.TABSCHEMA = 'AULADB'
    AND TAB.TYPE = 'T'  -- Considera apenas tabelas base (ignora views e aliases)

ORDER BY
    TAB.TABSCHEMA,
    TAB.TABNAME;

-- FIM DO SCRIPT
