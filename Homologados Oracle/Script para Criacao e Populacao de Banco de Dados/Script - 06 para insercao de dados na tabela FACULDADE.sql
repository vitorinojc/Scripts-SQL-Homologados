/* FMU - 
-- Cursos	:

-- Objetivo	:Inserir um grupo de tuplas no banco de dados criado em sala, na
			 tabela FACULDADE 
-- Data		: 
    		 O INSERT ALL faz parte do roll de instruções proprietária do Oracle
			 (PL/SQL)
*/
-- 
--
--
INSERT ALL
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 
			(450,'FEA','Faculdade de Economia e Administracao',650,'Avenida Corifeu de Azevedo Marques, 1517 - Butantan, Sao Paulo - SP')
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 			
			(451,'FMV','Faculdade de Medicina Veterinaria',651,'Rua Monte Alegre, 517 - Perdizes, Sao Paulo - SP')
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 			
			(452,'FTI','Faculdade de Tecnologia da Informacao',652,'Rua Cesario Galero, 448/475 - Tatuap‚, Sao Paulo - SP')
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 			
			(453,'FMD','Faculdade de Medicina',653,'Rua Isabel Schmidt, 349 - Santo Amaro, Sao Paulo - SP')
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 			
			(454,'FDIR','Faculdade de Direito',654,'Rua Artur de Azevedo, 1633 - 300 - Pinheiros, Sao Paulo - SP')
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 			
			(455,'FME','Faculdade de Matematica e Estatistica',655,'Rua Gen. Newton Estilac Leal, 354 - Pestana, Osasco')
		INTO C##T_TERNOITE.FACULADADE (codfaculdade,siglafaculdade,nomefaculdade,codunidade,endereco)
		VALUES 			
			(456,'FLL','Faculdade de Linguas e Letras',656,'Alameda Tocantins, 75 - Alphaville Indl - Barueri, Sao Paulo - SP')
SELECT * FROM dual;	