/* Script			: insert_titulacao_db2.sql
   Objetivo			: Inserir um grupo de até 1000 tuplas na tabela TITULACAO no IBM DB2
   Data de Criação	: 19/05/2025
   Autor			: Usuário Exemplo
   SGBD				: IBM DB2
   Versão do SGBD	: 12.1.1 e posterior
   Sistema Operacional Suportado: Windows, Linux (RHEL, SLES, Ubuntu)
   CPU				: Intel Xeon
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
   Obs 2			: Um cuidado com os valores de cada tupla é com os campos/colunas 
					  DATA.
					  O IBM DB2 segue o padrão ISO 8601, isto é, o formato YYYY-MM-DD.
					  Para usar formatos não-ISO, você pode especificar explicitamente 
					  o formato com funções como TO_DATE.
          Exemplo:
			INSERT INTO T_TERNOITE.VALORCURSO (codcurso, semletivo, ano, valor, majorado)
			VALUES (120, 1, 2023, 1302.00, TO_DATE('01/01/23', 'DD/MM/YY'));
*/
--   Inserção de múltiplas tuplas na tabela TITULACAO
INSERT ALL
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 
			(450,'FEA','Faculdade de Economia e Administracao',650,'Avenida Corifeu de Azevedo Marques, 1517 - Butantan, Sao Paulo - SP'),
			(451,'FMV','Faculdade de Medicina Veterinaria',651,'Rua Monte Alegre, 517 - Perdizes, Sao Paulo - SP'),
			(452,'FTI','Faculdade de Tecnologia da Informacao',652,'Rua Cesario Galero, 448/475 - Tatuape‚, Sao Paulo - SP'),
			(453,'FMD','Faculdade de Medicina',653,'Rua Isabel Schmidt, 349 - Santo Amaro, Sao Paulo - SP'),
			(454,'FDIR','Faculdade de Direito',654,'Rua Artur de Azevedo, 1633 - 300 - Pinheiros, Sao Paulo - SP'),
			(455,'FME','Faculdade de Matematica e Estatistica',655,'Rua Gen. Newton Estilac Leal, 354 - Pestana, Osasco'),
			(456,'FLL','Faculdade de Linguas e Letras',656,'Alameda Tocantins, 75 - Alphaville Indl - Barueri, Sao Paulo - SP'),
	