/* ==============================================================================
# Arquivo: import_csv_db2.py
# Projeto: Importação de Dados Corporativos
# Descrição: Script para importar um arquivo CSV com dezenas de milhares de linhas 
             para uma tabela no IBM Db2, utilizando o comando LOAD
# Autor							: [Seu Nome ou Nome da Equipe]
# Data de Criação				: 22/05/2025
# Versão						: 1.0.0
# Última Modificação			: 22/05/2025
# Modificado por				: [Seu Nome]
# Direitos Autorais				: [Nome da Empresa ou Organização] © 2025
# Licença						: Proprietária
# Dependências					: IBM DB2 versão 12.1.1 e/ou superior
# SGBD							: IBM Db2
# Versão do SGBD				: 12.1.1 e/ou posterior
# Plataforma(s) Operacional(is)	: Windows, UNIX e Linux (RHEL 8.6)
# Especificações de Hardware	:
#   - Processador(es)			: Intel Xeon Gold 6230
#   - Núcleos					: 20
#   - Memória					: 64 GB RAM
# Notas: 
#   - O comando LOAD é utilizado neste script por ser otimizado para grandes volumes 
      de dados (dezenas de milhares de linhas). Ele carrega dados diretamente no 
	  tablespace, ignorando verificações de integridade (como constraints) durante a 
	  carga, o que aumenta a performance. Após a carga, é necessário executar 
	  verificações manuais (ex.: SET INTEGRITY).
#   - O comando IMPORT, por outro lado, é mais lento, pois valida constraints e índices
      durante a importação, garantindo integridade imediata, mas com maior custo 
	  computacional. É adequado para volumes menores ou quando a validação imediata é 
	  necessária.
#   - Importância: LOAD é ideal para cenários de big data devido à sua velocidade, mas 
      requer cuidados adicionais com integridade. IMPORT é mais seguro para tabelas com
	  muitas restrições, mas menos eficiente para grandes volumes.
	  
# ==============================================================================
# Histórico de Revisões:
# Data       | Versão | Autor            | Descrição da Modificação
# -----------|--------|------------------|--------------------------------
# 22/05/2025 | 1.0.0  | [Seu Nome]       | Criação inicial do script
# ==============================================================================

IMPORTANTE: O LOAD tem um comportamento atipico no Data Studio, razão pela qual iremos
            fazer esta importação utilizando o Command Line Processor Administrator
			Observe que no CLP não podemos ter quebra de linhas por conta de não 
			reconhecimento, logo devemos copiar o código (Linha 52) a seguir e colar
			no CLP.

# ==============================================================================
# Código começa aqui
# ==============================================================================
*/
db2 LOAD FROM "C:\DB2\GRADE.CSV" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17) MESSAGES "C:\DB2\load_messages.txt" INSERT INTO AulaDB.GRADE (codmatricula, chavematricula, unidade, codcoordenador, siglacurso, codcurso,serie, coddisciplina, anoagenda, semletivo, sigladisciplina, codturma, siglaturno, horario, diasemana, codprofessor, codtitulacao)
/*
db2							: Inicia o comando no CLP do DB2, necessário para executar 
							  a instrução 
LOAD						: Carrega dados de um arquivo para uma tabela de forma 
							  eficiente, ideal para grandes volumes 
FROM						: Define a origem do arquivo de importação
"C:\DB2\GRADE.CSV"	    	: Especifica o caminho do arquivo CSV  
OF DEL						: Indica que o arquivo é do tipo delimitado (valores 
							  separados por um caractere, como ;) 
MODIFIED BY					: Permite personalizar o comportamento da carga com 
							  modificadores 
CODEPAGE=1208				: Define a codificação como UTF-8 (1208 é o codepage do DB2
							  para UTF-8) 
COLDEL;						: Especifica o delimitador de colunas como ponto e vírgula 
							  (;) 
METHOD P (1, 2, 3, 4, 5, 6, 
		  7, 8, 9, 10, 11, 
		  12, 13, 14, 15, 16,
		  17)				: Mapeia as colunas do CSV (posições 1 a 10) para os 
							  campos da tabela, na ordem 
MESSAGES "C:\DB2\LogArq.txt": Gera um arquivo de log para relatar o sucesso, 
			                  erros ou linhas rejeitadas 
INSERT INTO AulaDB.GRADE	: Define a tabela de destino, no schema AulaDB, para 
                              inserir os dados 
							  (codmatricula,chavematricula,unidade,codcoordenador,
							   siglacurso,serie,coddisciplina,anoagenda,semletivo,
							   sigladisciplina,codturma,siglaturno,horario,diasemana,
							   codprofessor,codtitulacao)
							   Lista os campos da tabela, na mesma ordem das colunas do
							   CSV
*/
-- Considerando que por questões de otimização o LOAD não não valida as restrições 
-- automaticamente, é necessário executar:
db2 SET INTEGRITY FOR AulaDB.GRADE IMMEDIATE CHECKED
-- Essa declaração verifica a chave primária ( chavematricula ) e as chaves estrangeiras
-- ( codcoordenador , coddisciplina, codprofessor, codtitulacao).
/*
Após carregar dados com o comando LOAD (como no seu caso com 9.999 registros na tabela
MATRICULA ), as estatísticas podem estar desatualizadas ou ausentes. Sem elas, o 
otimizador pode escolher planos de consulta ineficientes, levando a um desempenho ruim.
O RUNSTATS garante que o dicionário reflita o estado atual da tabela.
Para isto execute as instruções abaixo
*/
db2 RUNSTATS ON TABLE AulaDB.GRADE WITH DISTRIBUTION AND DETAILED INDEXES ALL