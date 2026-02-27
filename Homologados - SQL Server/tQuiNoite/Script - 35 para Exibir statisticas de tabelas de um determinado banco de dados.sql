/* FMU - Faculdades Metropolitanas Unidas
   Cursãos	:CST em Análise e Desenvolvimentão de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
    Disciplina	: Banco de Dados
    Objetivo	: Exibir estatisticas de todas as tabelas do banco
	de dados definido na linha 33
	Criacao		: 25/04/2023
	Atualizacao	: 02/10/2023
	Requisitos para rodar este Script
	*
	1. Habilite o modo full-text na sua instancia do SQL Server
    *
    2. Copie e cole este Script na janela de consulta do SQL Server Management Studio e;
	*
	Habilite o modo SQLCMD no menu de consulta 
	*
    3. Configure as seguintes variáveis de ambiente para 
	   a)o caminho / local dos arquivos com os dados de origem (csv)
	   b)o nome do banco de dados destino
	   c)o nome do schema
===============================================================================================
Obs:
	Caso não saiba como habilitar o full-text e o SQLCMD, acesse no 
	Ambiente de Aprendizagem (Moodle) o documento:
	"Orientações para rodar o "Script - 000 para criacao e população 
	 do banco de dados e tabelas (SQL Server)"
================================================================================================		 
*/
:setvar SqlSamplesSourceDataPath "C:\BDFmuQuiNoite\"
:setvar DatabaseName "BDFmuQuiNoite"
:setvar SchemaName   "tQuiNoite"
:setvar LangDefault  "us_english"
/* A Linha 41 contem uma configuração para o formado da data.Estas instruções fazem parte
   do TRANSACT SQL.
   Por padrão (Default) o SQL Server define as datas no formato yyyy-mm-dd, considerando que
   na nossa base de dados as datas estão no padrão dd-mm-yy, precisamos utilisar a configuração
   da linha 41. Mais informações sobre combinações de formato, acessa as páginas do SQL Server
*/
USE $(DatabaseName);
GO
SELECT
    schema_name(schema_id) AS 'Proprietário',
    T.name AS 'Tabela',
    sum(P.rows) AS 'Linhas / Tuplas'
FROM sys.tables AS T
INNER JOIN 
     sys.partitions AS P ON T.object_id = P.object_id 
	 AND P.index_id in (0,1)
GROUP BY schema_name(schema_id), T.name