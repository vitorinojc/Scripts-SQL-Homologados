CREATE TABLE grp01.HISTORICO0221
(	ra        		char(07) 		not null,
	nomealuno 		varchar (70) 	not null,
	nomedisciplina 	varchar(70) 	not null,
	mediabimestral 	decimal(5,2) 	not null, );
INSERT INTO 	grp01.HISTORICO0221 (ra, nomealuno, nomedisciplina, mediabimestral)
SELECT 			ra, nomealuno, nomedisciplina, mediabimestral
FROM 			grp01.HISTORICO0219
WHERE 			mediabimestral<6
ORDER BY 		nomedisciplina;