/* 
-- Cursos	:
 
-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
			 tabela PAGAMENTO 
-- Data		: 
    		 O INSERT ALL faz parte do roll de instruções proprietária do Oracle
			 (PL/SQL)

			 Lembre-se que pelo padrão SQL/ANSI/ISO só é possível inserir Uma
			 linha/tupla por vez, justamente para dar suporte às operações CRUD
*/
-- 
--
--
INSERT ALL
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES 
		(1,'Feminino','Genero Biologico')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(2,'Masculino','Genero Biologico')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(3,'Bi-Gendered (Bi-gênero)','Alguém que se identifica como homem e mulher ao mesmo tempo')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(4,'Cross-Dresser','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(5,'Drag-King','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(6,'Drag-Queen','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(7,'Femme Queen','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(8,'Female-to-Male (Fêmea-para-macho)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(9,'FTM','Uma pessoa trans que nasceu num corpo de mulher, e agora vive como um homem e tem uma identidade de gênero masculina')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(10,'Gender Bender (Gênero fronteiriço)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(11,'Genderqueer','Alguém que cuja identidade fica fora do sistema de dois gêneros (ou seja, homem/mulher)')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(12,'Male-To-Female (Macho-para-fêmea)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(13,'MTF','Uma pessoa trans que nasceu num corpo de homem, e agora vive como uma mulher e tem uma identidade de gênero feminina')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(14,'Non-Op','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(15,'Hijra','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(16,'Pangender (Pangênero)','O pangênero é similar ao andrógino, no sentido de que a pessoa se identifica como um terceiro gênero com algum tipo de combinação dos aspectos tanto masculinos como femininos')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(17,'Transexual/Transsexual','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(18,'Trans Person (Pessoa trans)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(19,'Woman (Mulher)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(20,'Man (Homem)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(21,'Butch','Uma pessoa masculina de qualquer sexo pode ser descrita como butch, embora seja mais comum usar o termo para mulheres com traços mais masculinos, masculinizados ou masculinizantes')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(22,'Two-Spirit (espirito duplo)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(23,'Trans','Este é um termo inclusivo, que se refere às muitas maneiras que uma pessoa pode transcender ou até mesmo transgredir o gênero ou as normas de gênero ')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(24,'Agender (Agenero)','Alguém que no se identifica com qualquer tipo de identidade de gêner')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(25,'Third Sex (Terceiro sexo)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(26,'Gender Fluid (Gênero fluido)','Alguém cuja identidade de gênero e apresentação no se limita a apenas uma categoria de gênero. ')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(27,'Non-Binary Transgender (transgênero nao binário)','Pessoas qeu se identificam como no-binárias desprezam a ideia de uma dicotomia entre macho e fêmea')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(28,'Androgyne (androgino)','Alguém que nao se identifica, nem se apresenta, como apenas como homem ou mulher. “Andrógino” é utilizado por quem tem qualidades masculinas e femininas e se considera um terceiro gênero separado')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(29,'Gender-Gifted','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(30,'Gender Bender','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(31,'Femme','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(32,'Person of Transgender Experience (Pessoa em experiência transgênera)','Um termo genérico que inclui todas as pessoas que têm um gênero que tradicionalmente no são associados a seu sexo')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(33,'Queer','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(34,'Cis-Woman (Mulher cis)','uma mulher que se identifica com/ se apresenta como do gênero feminino.')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(35,'Cis-Men (Homem Cis)','um homem que se identifica com/ se apresenta como do gênero masculino')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(36,'Cisgender (Cisgenero)','ma pessoa que tem a identidade de gênero comumente associada a seu sexo biológico (por exemplo, alguém que é considerada mulher quando nasce e vive como uma mulher)')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(37,'trans-man (Trans Homem)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(38,'trans-woman (Trans Mulher)','')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(39,'transsexual man (Home Transexual)','alguém que nasceu num corpo feminino e realizou a transição (por meio de cirurgia e/ou hormônios) para viver como um homem.')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(40,'transsexual woman (Mulher Transexual)','alguém que nasceu num corpo masculino e realizou a transição (por meio de cirurgia e/ou hormônios) para viver como uma mulher.')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(41,'transmale (Transmasculino)','Alguém que nasceu num corpo do sexo feminino e se identifica como alguém masculino, mas no se identifica completamente como homem')
	INTO C##T_TERNOITE.GENERO (codgenero,genero, descricao)
	VALUES
		(42,'transfeminine (Transfeminino)','Alguém que nasceu num corpo do sexo masculino e se identifica como alguém feminino, mas no se identifica completamente como mulher')
SELECT * FROM dual;
/*	A declaração SELECT * FROM dual; no comando INSERT ALL, está essencialmente 
	dizendo ao banco de dados que não precisa buscar dados de outra tabela. 
	Em vez disso, o objetivo principal é inserir os dados especificados 
	diretamente. Isso é útil em situações onde você deseja inserir múltiplas 
	linhas em uma tabela de uma só vez, sem precisar de uma tabela de origem 
	para os dados.
*/