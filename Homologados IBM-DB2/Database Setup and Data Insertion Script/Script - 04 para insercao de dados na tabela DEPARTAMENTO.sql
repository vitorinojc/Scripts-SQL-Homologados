/* 	Script			: insert_departamento_db2.sql
	Objetivo		: Inserir um grupo de até 1000 tuplas na tabela DEPARTAMENTO no IBM DB2
	Data de Criação	: 19/05/2025
	Autor			: Usuário Exemplo
	SGBD			: IBM DB2
	Versão do SGBD	: 12.1.1 e posterior
	Sistema Operacional 
	Suportado		: Windows, Linux (RHEL, SLES, Ubuntu)
	CPU				: Intel Xeon
	Família da CPU	: x86_64
	Número de Cores	: 8
	Memória RAM: 16 GB
	Obs				: Esta é a sintaxe para INSERT de múltiplas linhas, conforme o 
					  padrão SQL/ANSI/ISO desde o padrão SQL:1999. Essa extensão, 
					  chamada "row value constructor list", permite especificar uma 
					  lista de tuplas na cláusula VALUES, separadas por vírgulas,
					  sendo a última linha do script finalizada com ponto e vírgula (;).
					  Em tese, o valor limite para o número de linhas é de 32.767 
					  valores ou 2 MiB para o tamanho do script.
	Obs 2			: Um cuidado com os valores de cada tupla é com os campos/colunas 
				      DATA.
					  O IBM DB2 segue o padrão ISO 8601, isto é, o formato YYYY-MM-DD.
					  Para usar formatos não-ISO, você pode especificar explicitamente 
					  o formato com funções como TO_DATE.
        Exemplo:
				INSERT INTO AULADB.VALORCURSO (codcurso, semletivo, ano, valor, majorado)
				VALUES (120, 1, 2023, 1302.00, TO_DATE('01/01/23', 'DD/MM/YY'));
*/
-- Inserção de múltiplas tuplas na tabela DEPARTAMENTO
INSERT INTO AULADB.DEPARTAMENTO (coddepto, nomedepto, codfaculdade, codcoordenador)
VALUES
    ('211', 'Matemática'				, '311', '100368'),
    ('212', 'Sistemas da Informação'	, '312', '100304'),
    ('213', 'Ciência da Computacao'		, '313', '100032'),
    ('214', 'Comunicação e Expressão'	, '314', '100333'),
    ('215', 'Administração'				, '315', '5'	 ),
    ('216', 'Ciências Contabeis'		, '316', '100216'),
    ('217', 'Tecnologia da Informacao'	, '317', '100576'),
    ('218', 'Pedagogia'					, '318', '100145'),
    ('219', 'Historia'					, '319', '100018'),
    ('220', 'Geografia'					, '320', '100026'),
    ('221', 'Tecnologia da Gestao'		, '321', '100710');