/* FMU - Faculdades Metropolitanas Unidas
    Cursos	:CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
    Objetivo	:Importação de volume de dados no MySQL
    Data: Segundo Semestre 2021
    Aplica-se toda vez em que tiver a necessidade de inserir acima de 1000 tuplas
    O Conjunto de instruções LOAD DATA INFILE faz parte do roll de instruções SQL do MySQL
  */
# Abrir o arquivo
USE BancoDadosFMU20212;
#
# Se a variavel glogal "local_infile" estiver OFF, o script reportará erro, caso contrário deverá rodar sem qualquer problema
SET GLOBAL local_infile = TRUE;
#
# A instrução LOAD DATA INFILE é correspondente ao BULK INSERT do SQL Server, mas com uma rigidez preocupante
# 1) Se a variavel glogal "local_infile" estiver OFF, o script reportará erro, caso contrário deverá rodar sem qualquer problema
# 2) A variável secure-file-priv deverá ser configurada desta maneira secure-file-priv="" no arquivo my.ini que está no diretorio
#    C:\ProgramData\MySQL\MySQL Server 8.0\
# 3) O caminho onde encontra o arquivo que contem os dados a serem carregados na tabela deve ser o mesmo abaixo, isto é:
#    'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/[ArquivoOrigem.csv]' 
# 4) Outra preocupação que se deve ter no processo é o formato dos dados do arquivo ORIGEM
# 
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/GRADE.csv' 
INTO TABLE grp01.GRADE
#
# Se no arquivo original tiver sinais gráficos (sinais diacríticos) da nossa lingua é conveniente a linha a seguir
# O Unicode UTF8MB4, contém cerca de 1 milhão de símbolos, considerando o ALFABETO e os sinais diacríticos
# CHARACTER SET UTF8MB4
# Quando mesmo configurando o Unicode UTF8MB4, o MySQL continuar apresentando erro de Unicode, uma opcao e utilizar
# o Suplemento Latin-1 (Bloco Unicode) que codifica a faixa superior do ISO 8859-1? 80( U+0080) a FF(U+00FF)
CHARACTER SET LATIN1
#
# Definindo qual é o separador de COLUNAS e/ou COLUNAS
FIELDS TERMINATED BY ';'
#
# Definindo que as COLUNAS / CAMPOS serão envolvidos por apostrofo ou plic.
ENCLOSED BY '"'
#
# As linhas serão terminadas pelos caracteres \r\n ou 0A0D em hexadecimal
LINES TERMINATED BY '\r\n'
#
# A próxima linha é para ignorar o CABEÇALHO no processo de inserção.
IGNORE 1 LINES
#
# Definindo quais colunas serão inseridas
(codmatricula, chavematricula, unidade, codcoordenador, siglacurso, codcurso, serie, coddisciplina, anoagenda,
 semletivo, sigladisciplina, codturma, siglaturno, horario,	diasemana,	codprofessor,	titulacao)
#
# para não ter que converter todas as data do arquivo original, utilizamos a instrução SET como definido abaixo.
# SET datanasc = STR_TO_DATE(@dataN, '%d/%m/%Y');
# Final do script.