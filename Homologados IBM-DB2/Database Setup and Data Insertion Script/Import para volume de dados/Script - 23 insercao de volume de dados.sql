/* ====================================================================================
# Arquivo				: Script - 22 insercao de volume GRADE.sql
# Projeto				: Importação de Dados Corporativos
# Descrição				: Script para importar um arquivo CSV com dezenas de milhares 
#						  de linhas para uma tabela no IBM Db2, utilizando o comando 
#                         IMPORT via SYSPROC.ADMIN_CMD no DMC 3.1.x, formatado para 
#                         execução via JDBC.
#            			  Arquivo origem: GRADE.csv e Tabela destino AdminDB.GRADE
# Autor					: [Seu Nome ou Nome da Equipe]
# Data de Criação		: 22/05/2025
# Versão				: 2.2.0
# Última Modificação	: 18/08/2025
# Modificado por		: [Seu Nome]
# Direitos Autorais		: [Nome da Empresa ou Organização] © 2025
# Licença				: Proprietária
# Dependências			: IBM Db2 versão 11.5 ou superior, DMC versão 3.1.x, JDBC
# SGBD					: IBM Db2
# Versão do SGBD		: 11.5 ou posterior
# Plataforma(s) 
# Operacional(is)		: Windows, UNIX e Linux (RHEL 8.6 ou compatível)
# Especificações de 
# Hardware				:
#   - Processador(es): Intel Xeon Gold 6230 ou equivalente
#   - Núcleos: 20
#   - Memória: 64 GB RAM
# Notas:
#   - Este script utiliza o comando IMPORT executado via SYSPROC.ADMIN_CMD, adequado 
#     para o DMC 3.1.x, garantindo validação automática de constraints e índices.
#
#   - O comando IMPORT é fornecido como uma única string contínua dentro do 
#     SYSPROC.ADMIN_CMD, pois o caractere de continuação (\) não é suportado em 
#     execuções via JDBC, evitando erros de sintaxe (SQLCODE=-104, SQLSTATE=42601).
#
#   - A formatação do script usa quebras de linha para legibilidade, mas a string do 
#     comando é concatenada em uma única linha para o SYSPROC.ADMIN_CMD.
#
#   - O schema da tabela foi atualizado para AdminDB, conforme log de execução.
#
#   - O parâmetro MESSAGES não é suportado no DMC, e os logs são gerenciados pelo 
#     ambiente do DMC ou JDBC.
#
#   - Após a importação, o comando RUNSTATS atualiza as estatísticas da tabela para 
#     otimizar consultas futuras.
#
#   - O script assume que o arquivo CSV está codificado em UTF-8 (CODEPAGE=1208) e usa 
#     ponto e vírgula (;) como delimitador de colunas.
# ====================================================================================
# Histórico de Revisões:
# Data      |Versão| Autor            | Descrição da Modificação
# ----------|------|------------------|------------------------------------------------
# 22/05/2025|1.0.0 | [Seu Nome]       | Criação inicial do script com LOAD
# 18/08/2025|2.0.0 | [Seu Nome]       | Adaptação p/ DMC 3.1.x, substituição p/IMPORT
# ====================================================================================
*/
-- Executa o comando IMPORT via SYSPROC.ADMIN_CMD para importar dados do arquivo CSV
CALL SYSPROC.ADMIN_CMD('
    IMPORT FROM ''/db2/GRADE.CSV'' 
    OF DEL 
    MODIFIED BY CODEPAGE=1208 COLDEL; 
    METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17) 
    INSERT INTO AdminDB.GRADE (codmatricula, chavematricula, unidade, codcoordenador,
							   siglacurso, codcurso, serie, coddisciplina, anoagenda,
							   semletivo, sigladisciplina, codturma, siglaturno, horario,
							   diasemana, codprofessor, codtitulacao)
');
/*
CALL SYSPROC.ADMIN_CMD      : Chama a procedure administrativa para executar comandos no DMC via JDBC
IMPORT FROM                 : Define o comando de importação de dados
"C:\DB2\GRADE.CSV"      	: Especifica o caminho do arquivo CSV
OF DEL                     	: Indica que o arquivo é do tipo delimitado (valores separados por ;)
MODIFIED BY                	: Permite personalizar o comportamento da importação
CODEPAGE=1208              	: Define a codificação como UTF-8 (1208 é o codepage do Db2 para UTF-8)
COLDEL;                   	: Especifica o delimitador de colunas como ponto e vírgula (;)
METHOD P (1, 2, 3)         	: Mapeia as colunas do CSV (posições 1 a 3) para os campos da tabela
INSERT INTO AdminDB.GRADE: Define a tabela de destino no schema AdminDB
(ra, codcurso, codbolsa)   	: Lista os campos da tabela na ordem correspondente às colunas do CSV
*/
-- O comando IMPORT valida automaticamente chaves primárias e estrangeiras,
-- não sendo necessário executar SET INTEGRITY como no LOAD.
-- Atualiza as estatísticas da tabela para otimizar consultas futuras
CALL SYSPROC.ADMIN_CMD(
    'RUNSTATS ON TABLE AdminDB.GRADE WITH DISTRIBUTION AND DETAILED INDEXES ALL'
)
/*
RUNSTATS                   : Atualiza as estatísticas da tabela para refletir o estado
                             atual
WITH DISTRIBUTION          : Inclui estatísticas de distribuição dos dados
AND DETAILED INDEXES ALL   : Coleta estatísticas detalhadas para todos os índices
*/