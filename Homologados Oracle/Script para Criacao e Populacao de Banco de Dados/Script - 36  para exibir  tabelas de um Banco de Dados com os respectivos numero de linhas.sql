/* 
 
   Cursos	  : 
    Disciplina: Banco de Dados
    Objetivo  : Exibir todas as tabelas e respectivas linhas de um BANCO DE DADOS
	            Estas informações são extraidas das Views do Catálogo de dados
    Data      : 

*/
-- Esta consulta irá fornecer informações detalhadas sobre tabelas, índices e 
-- estatísticas das tabelas acessíveis ao usuário especificado 
-- (neste caso, 'C##T_TERNOITE')

SELECT 
	-- O proprietário (schema/user) da tabela
    t.owner,        
	-- O nome da tabela
    t.table_name,   
	-- O número estimado de linhas na tabela (estatística coletada)
    t.num_rows,     
	-- O número de blocos ocupados pela tabela no disco (ajuda a medir o uso de 
	-- espaço)
    t.blocks,       
	-- A última data em que as estatísticas da tabela foram coletadas
    s.last_analyzed,
	-- O nome do índice (se houver) associado à tabela
    i.index_name,   
	-- Se o índice é único ('UNIQUE') ou não ('NONUNIQUE')
    i.uniqueness    
FROM 
    all_tables t
    -- A view 'ALL_TABLES' fornece informações sobre as tabelas acessíveis ao 
	-- usuário, como número de linhas,o espaço ocupado (blocos) e o proprietário. 
	-- Estamos aliando essa view às informações sobre índices e estatísticas.

-- Fazendo a junção com a view 'ALL_INDEXES' para obter informações sobre índices
LEFT JOIN 
    all_indexes i ON t.table_name = i.table_name AND t.owner = i.owner
    -- Estamos fazendo um LEFT JOIN com 'ALL_INDEXES' para trazer as informações 
	-- sobre índices.
    -- Usamos a correspondência baseada no nome da tabela e no proprietário 
	-- (owner) para garantir que estamos associando os índices corretos a cada
	-- tabela. Um LEFT JOIN é usado para garantir que tabelas sem índices ainda
	-- apareçam no resultado.

-- Fazendo a junção com a view 'ALL_TAB_STATISTICS' para obter estatísticas detalhadas
LEFT JOIN 
    all_tab_statistics s ON t.table_name = s.table_name AND t.owner = s.owner
    -- Também fazemos um LEFT JOIN com a view 'ALL_TAB_STATISTICS' para trazer 
	-- informações sobre as estatísticas das tabelas, como a última vez que as 
	-- estatísticas foram coletadas.
    -- Usamos a correspondência pelo nome da tabela e o proprietário.

-- Filtrando o resultado para retornar apenas as tabelas do schema 'C##T_TERNOITE'
WHERE 
    t.owner = 'C##T_TERNOITE';
    -- Aqui estamos filtrando o resultado para mostrar apenas as tabelas que 
	-- pertencem ao
    -- schema 'C##T_TERNOITE'. Isso permite focar apenas no schema específico.
-- FIM DO SCRIPT

