/* Script			: insert_valorhoraaula_db2.sql
   Objetivo			: Inserir um grupo de até 1000 tuplas na tabela VALORHORAAULA no IBM DB2
   Data de Criação	: 19/05/2025
   Autor			: Usuário Exemplo
   SGBD				: IBM DB2
   Versão do SGBD	: 12.1.1 e posterior
   Sistema Operacional 
   Suportado		: Windows, Linux (RHEL, SLES, Ubuntu)
   CPU: Intel Xeon
   Família da CPU	: x86_64
   Número de Cores	: 8
   Memória RAM		: 16 GB
   Obs				: Esta é a sintaxe para INSERT de múltiplas linhas, conforme o 
					  padrão SQL/ANSI/ISO desde o padrão SQL:1999. Essa extensão, 
					  chamada "row value constructor list", permite especificar uma 
					  lista de tuplas na cláusula VALUES, separadas por vírgulas,
					  sendo a última linha do script finalizada com ponto e vírgula (;).
					  Em tese, o valor limite para o número de linhas é de 32.767 
					  valores ou 2 MiB para o tamanho do script.
   Obs 2			: Um cuidado com os valores de cada tupla é com os campos/colunas DATA.
					  O IBM DB2 segue o padrão ISO 8601, isto é, o formato YYYY-MM-DD.
				      Para usar formatos não-ISO, você pode especificar explicitamente o formato
					  com funções como TO_DATE.
          Exemplo:
			INSERT INTO T_TERNOITE.VALORCURSO (codcurso, semletivo, ano, valor, majorado)
			VALUES (120, 1, 2023, 1302.00, TO_DATE('01/01/23', 'DD/MM/YY'));
*/
--   Inserção de múltiplas tuplas na tabela VALORHORAAULA
INSERT INTO T_TERNOITE.VALORHORAAULA (codpagamento, codtipocurso, codtitulacao, nivel, codcarreira, valorhoraaula, horaatividade, DSR)
VALUES
    (11, 3, 1, 1, 1, 50.00, 0.050, 0.166666667),
    (12, 1, 1, 2, 2, 60.00, 0.050, 0.166666667),
    (13, 3, 2, 1, 3, 70.00, 0.050, 0.166666667),
    (14, 1, 2, 2, 4, 80.00, 0.050, 0.166666667),
    (15, 2, 2, 3, 5, 90.00, 0.050, 0.166666667),
    (16, 3, 3, 1, 6, 110.00, 0.050, 0.166666667),
    (17, 1, 3, 2, 7, 120.00, 0.050, 0.166666667),
    (18, 2, 3, 3, 8, 130.00, 0.050, 0.166666667),
    (19, 4, 3, 4, 9, 140.00, 0.050, 0.166666667),
    (20, 3, 4, 1, 10, 160.00, 0.050, 0.166666667),
    (21, 1, 4, 2, 11, 170.00, 0.050, 0.166666667),
    (22, 2, 4, 3, 12, 180.00, 0.050, 0.166666667),
    (23, 4, 4, 4, 13, 190.00, 0.050, 0.166666667),
    (24, 3, 5, 1, 14, 220.00, 0.050, 0.166666667);