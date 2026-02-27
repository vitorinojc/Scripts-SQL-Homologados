/* 	Script			: insert_valorcurso_db2.sql
	Objetivo		: Inserir um grupo de até 1000 tuplas na tabela VALORCURSO no 
			          IBM DB2
	Data de Criação	: 19/05/2025
	Autor			: Usuário Exemplo
	SGBD			: IBM DB2
	Versão do SGBD	: 12.1.1 e posterior
	Sistema Operacional 
	Suportado		: Windows,Linux (RHEL, SLES, Ubuntu)
	CPU				: Intel Xeon
	Família da CPU	: x86_64
	Número de Cores	: 8
	Memória RAM		: 16 GB
	Obs				: Esta é a sintaxe para INSERT mais de uma linha.
	                  Este é um padrão SQL/ANSI/ISO desde o padrão SQL:1999
					  Essa extensão, chamada "row value constructor list" , permite 
					  especificar uma lista de tuplas na cláusula VALUES , 
					  separadas por vírgulas, sendo a última linha do script finalizada
					  com ";" ponto e vírgula.
					  Em tese o valor limite para o numero de linhas é de 37.767 valores ou
					  2 MiB para o tamanho do script.
	Obs 2			: Um cuidado com os valores de cada tupla é com os campos/colunas
                      DATA. O IBM DB2 segue o padrão ISO 8601, isto é, o formato
					  YYYY-MM-DD 	
					  Para usar formatos não-ISO, você pode especificar explicitamente o 
					  formato com funções como TO_DATE
					  Exemplo
					  INSERT INTO AulaDB.VALORCURSO (codcurso, semletivo, ano, valor, majorado)
					  VALUES (120, 1, 2023, 1302.00, TO_DATE('01/01/23', 'DD/MM/YY'));
					  
*/
-- Inserção de múltiplas tuplas na tabela VALORCURSO
INSERT INTO AulaDB.VALORCURSO (codcurso, semletivo, ano, valor, majorado)
VALUES
    (120, 1, 2023, 1302.00, '2023-01-01'),
    (121, 1, 2023, 1796.00, '2023-01-01'),
    (122, 1, 2023, 1229.00, '2023-01-01'),
    (123, 1, 2023, 1704.00, '2023-01-01'),
    (124, 1, 2023, 1417.00, '2023-01-01'),
    (125, 1, 2023, 1481.00, '2023-01-01'),
    (126, 1, 2023, 1693.00, '2023-01-01'),
    (127, 1, 2023, 1584.00, '2023-01-01'),
    (128, 1, 2023, 1712.00, '2023-01-01'),
    (129, 1, 2023, 1358.00, '2023-01-01'),
    (130, 1, 2023, 1297.00, '2023-01-01'),
    (131, 1, 2023, 1659.00, '2023-01-01'),
    (132, 1, 2023, 1350.00, '2023-01-01'),
    (133, 1, 2023, 1691.00, '2023-01-01'),
    (134, 1, 2023, 1371.00, '2023-01-01'),
    (135, 1, 2023, 1394.00, '2023-01-01'),
    (136, 1, 2023, 1217.00, '2023-01-01'),
    (137, 1, 2023, 1779.00, '2023-01-01'),
    (138, 1, 2023, 1572.00, '2023-01-01'),
    (139, 1, 2023, 1541.00, '2023-01-01'),
    (140, 1, 2023, 1784.00, '2023-01-01'),
    (141, 1, 2023, 1348.00, '2023-01-01'),
    (142, 1, 2023, 1303.00, '2023-01-01'),
    (143, 1, 2023, 1532.00, '2023-01-01');