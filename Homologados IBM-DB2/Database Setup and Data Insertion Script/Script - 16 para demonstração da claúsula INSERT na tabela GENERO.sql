/* Script			: insert_GENERO_db2.sql
   Objetivo			: Inserir um grupo de até 1000 tuplas na tabela GENERO no IBM DB2
   Data de Criação	: 19/05/2025
   Autor			: Usuário Exemplo
   SGBD				: IBM DB2
   Versão do SGBD	: 12.1.1 e posterior
   Sistema Operacional 
   Suportado		: Windows, Linux (RHEL, SLES, Ubuntu)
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
					  o formato com funções como TO_DATE ou DATE.
          Exemplo:
				INSERT INTO AULADB.PROFESSOR(codprofessor,nomeprofessor,datanasc,
				                             codgenero,datadmissao,codtitulacao,
											 coddepto, codregime)
				VALUES
											(1,'Adriano Alyne III',DATE('1991-04-01'),
											 10,DATE('2012-11-12'),1,215,3),
*/
--Inserção de tuplas na tabela GENERO
--
INSERT INTO AulaDB.GENERO (codgenero,genero, descricao)
VALUES 
(1,'Feminino','Genero Biologico'),
(2,'Masculino','Genero Biologico'),
(3,'Bi-Gendered (Bi-gênero)','Alguém que se identifica como homem e mulher ao mesmo tempo'),
(4,'Cross-Dresser',''),
(5,'Drag-King',''),
(6,'Drag-Queen',''),
(7,'Femme Queen',''),
(8,'Female-to-Male (Fêmea-para-macho)',''),
(9,'FTM','Uma pessoa trans que nasceu num corpo de mulher, e agora vive como um homem e tem uma identidade de gênero masculina'),
(10,'Gender Bender (Gênero fronteiriço)',''),
(11,'Genderqueer','Alguém que cuja identidade fica fora do sistema de dois gêneros (ou seja, homem/mulher)'),
(12,'Male-To-Female (Macho-para-fêmea)',''),
(13,'MTF','Uma pessoa trans que nasceu num corpo de homem, e agora vive como uma mulher e tem uma identidade de gênero feminina'),
(14,'Non-Op',''),
(15,'Hijra',''),
(16,'Pangender (Pangênero)','O pangênero é similar ao andrógino, no sentido de que a pessoa se identifica como um terceiro gênero com algum tipo de combinação dos aspectos tanto masculinos como femininos'),
(17,'Transexual/Transsexual',''),
(18,'Trans Person (Pessoa trans)',''),
(19,'Woman (Mulher)',''),
(20,'Man (Homem)',''),
(21,'Butch','Uma pessoa masculina de qualquer sexo pode ser descrita como butch, embora seja mais comum usar o termo para mulheres com traços mais masculinos, masculinizados ou masculinizantes'),
(22,'Two-Spirit (espirito duplo)',''),
(23,'Trans','Este é um termo inclusivo, que se refere às muitas maneiras que uma pessoa pode transcender ou até mesmo transgredir o gênero ou as normas de gênero '),
(24,'Agender (Agenero)','Alguém que nao se identifica com qualquer tipo de identidade de gênero'),
(25,'Third Sex (Terceiro sexo)',''),
(26,'Gender Fluid (Gênero fluido)','Alguém cuja identidade de gênero e apresentação no se limita a apenas uma categoria de gênero. '),
(27,'Non-Binary Transgender (transgênero no binário)','Pessoas qeu se identificam como no-binárias desprezam a ideia de uma dicotomia entre macho e fêmea'),
(28,'Androgyne (androgino)','Alguém que nao se identifica, nem se apresenta, como apenas como homem ou mulher. “Andrógino” é utilizado por quem tem qualidades masculinas e femininas e se considera um terceiro gênero separado'),
(29,'Gender-Gifted',''),
(30,'Gender Bender',''),
(31,'Femme',''),
(32,'Person of Transgender Experience (Pessoa em experiência transgênera)','Um termo genérico que inclui todas as pessoas que têm um gênero que tradicionalmente no são associados a seu sexo'),
(33,'Queer',''),
(34,'Cis-Woman (Mulher cis)','uma mulher que se identifica com/ se apresenta como do gênero feminino.'),
(35,'Cis-Men (Homem Cis)','um homem que se identifica com/ se apresenta como do gênero masculino'),
(36,'Cisgender (Cisgenero)','uma pessoa que tem a identidade de gênero comumente associada a seu sexo biológico (por exemplo, alguém que é considerada mulher quando nasce e vive como uma mulher)'),
(37,'trans-man (Trans Homem)',''),
(38,'trans-woman (Trans Mulher)',''),
(39,'transsexual man (Home Transexual)','alguém que nasceu num corpo feminino e realizou a transição (por meio de cirurgia e/ou hormônios) para viver como um homem.'),
(40,'transsexual woman (Mulher Transexual)','alguém que nasceu num corpo masculino e realizou a transição (por meio de cirurgia e/ou hormônios) para viver como uma mulher.'),
(41,'transmale (Transmasculino)','Alguém que nasceu num corpo do sexo feminino e se identifica como alguém masculino, mas no se identifica completamente como homem'),
(42,'transfeminine (Transfeminino)','Alguém que nasceu num corpo do sexo masculino e se identifica como alguém feminino, mas no se identifica completamente como mulher');