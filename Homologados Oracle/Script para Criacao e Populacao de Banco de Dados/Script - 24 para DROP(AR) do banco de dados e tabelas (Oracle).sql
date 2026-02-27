/* 
   Cursos	     : CST em Análise e Desenvolvimento de Sistemas
                   CST em Sistemas para Internet
			       BEL em Sistemas de Informação
			       BEL em Ciência da Computação
			       CST em BIG DATA
    Disciplina   : Banco de Dados
    Objetivo	 : DROP(AR) um banco de dados no Oracle Database
	Justividativa: Haverá situações onde ao tentar DROP(AR) um banco de dados, o Oracle Database apresentará a seguinte
	               mensagem "ORA-00900: invalid SQL statement"
				   Isto ocorre porque no Oracle Database, não existe um comando 
				   SQL direto para "DROP DATABASE" como ocorre em alguns outros 
				   sistemas de gerenciamento de banco de dados, como o MySQL. 
				   Para excluir um banco de dados no Oracle, você precisa seguir 
				   um processo específico, pois o Oracle trata um banco de dados 
				   como um conjunto de arquivos no sistema operacional 
				   (datafiles, control files, redo log files, etc.).
					Além disso, se o usuário não tiver concessões no nível DBA, as seguintes
					mensagens serão exibidas ao usuário:
					
					ORA-01031: insufficient privileges
					ORA-01116: error in opening database file <file_id>
					ORA-01110: data file <file_path> not found
					ORA-27041: unable to open file
					ORA-01507: database not mounted
					ORA-01157: cannot identify/lock data file <file_number>
					ORA-01110: data file <file_path>

    Data		 : 

	O processo para "dropar" um banco de dados Oracle envolve os seguintes passos:
	Encerrar a instância: Primeiramente, você deve parar a instância do banco de 
	dados que deseja remover. Para isso, você pode utilizar, no terminal/command
	os comandos abaixo:

	SHUTDOWN IMMEDIATE;

	Remover os arquivos do banco de dados manualmente: Após a instância ser 
	desligada, você deve remover os arquivos do banco de dados (datafiles, control
	files, redo log files, etc.) diretamente no sistema operacional. 
	Esses arquivos geralmente estão localizados em diretórios específicos no 
	servidor.

	Você pode encontrar a localização desses arquivos utilizando a seguinte consulta
	SQL enquanto o banco de dados estiver ativo:
	
	SELECT name FROM v$datafile;
	SELECT member FROM v$logfile;
	SELECT name FROM v$controlfile;

    Trabalhoso não? Mas não desanime. A partir do Oracle 10g, existe um comando 
	específico no modo de recuperação de desastres (Oracle RMAN - Recovery Manager)
	que pode ser utilizado para remover o banco de dados completo, incluindo os 
	arquivos físicos:
		Entre no RMAN e conecte-se ao banco de dados que você deseja dropar:
		rman TARGET SYS/<senha>@<SID>
		Em seguida, use o comando:
		DROP DATABASE;
	Esse comando remove o banco de dados e os arquivos físicos associados 
	(datafiles, control files, etc.).
	
	Mas este processo só funciona o terminal/command	

--*/
