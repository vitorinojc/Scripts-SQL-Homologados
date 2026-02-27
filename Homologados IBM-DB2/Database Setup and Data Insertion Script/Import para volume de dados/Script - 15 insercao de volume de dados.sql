/*
# Arquivo		: import_csv_dmc.py
# Projeto		: Importação de Dados Corporativos
# Descrição		: Script adaptado para importar um arquivo CSV com dezenas de milhares 
#				  de linhas para uma tabela no IBM Db2 via IBM Db2 Data Management 
#                 Console (DMC) versão 3.1.x, utilizando o comando IMPORT em vez de 
#                 LOAD, para compatibilidade com execução via SQL.
#                 A tabela destino é AdminDB.MATRICULA e o arquivo fonte: MATRICULA.csv
# Autor			: [Seu Nome ou Nome da Equipe]
# Data de 
# Criação		: 12/08/2025
# Versão		: 2.0.0
# Última 
# Modificação	: 14/08/2025
# Modificado 
# por			: [Seu Nome]
# Direitos 
# Autorais		: [Nome da Empresa ou Organização] © 2025
# Licença		: Proprietária
# Dependências	: IBM DB2 versão 11.5 e/ou superior, com acesso via IBM Db2 Data Management Console (DMC) versão 3.1.x
# SGBD			: IBM Db2
# Versão do SGBD: 11.5 e/ou posterior
# Plataforma 
# Operacional	: Windows, UNIX e Linux (RHEL 8.6)
# Especificações 
# de Hardware	:
#   - Processador(es): Intel Xeon Gold 6230
#   - Núcleos: 20
#   - Memória: 64 GB RAM
# Notas: 
#   - Esta versão adapta o script original (que usava LOAD via CLP) para execução no DMC, 
#     utilizando IMPORT via procedimento armazenado SYSPROC.ADMIN_CMD. O IMPORT valida 
#     constraints e índices durante a importação, garantindo integridade imediata, mas é 
#     mais lento que LOAD para grandes volumes de dados.
#
#   - No DMC (interface web-based), comandos de utilitários como IMPORT são executados 
#     no editor de SQL usando CALL SYSPROC.ADMIN_CMD, o que permite rodar no servidor. 
#     O arquivo CSV deve estar no servidor Db2 (não no cliente local), pois o caminho é
#     resolvido no servidor. Se necessário, transfira o arquivo via FTP ou outro meio.
#
#   - Diferente do LOAD, o IMPORT não requer execução de SET INTEGRITY após a importação, 
#     pois valida restrições automaticamente.
#   - Após a importação, é recomendado executar RUNSTATS para atualizar as estatísticas 
#     da tabela e otimizar consultas futuras.
#   - Importância: Esta adaptação prioriza compatibilidade com o DMC e integridade de 
#     dados, sendo ideal para ambientes onde a validação imediata é crucial, mesmo com 
#     possível redução de performance em volumes muito grandes.
#   - Observações adicionais: Mensagens de erro são capturadas nos logs do DMC ou no 
#     db2diag.log do servidor. O arquivo CSV deve ter datas no formato YYYY-MM-DD para 
#     colunas DATE, e o delimitador é ponto e vírgula (;).

# ==============================================================================
# Histórico de Revisões:
# Data       | Versão | Autor            | Descrição da Modificação
#                                                                         
# 22/05/2025 | 1.0.0  | [Seu Nome]       | Criação inicial do script (versão LOAD via CLP)
# 12/08/2025 | 2.0.0  | [Seu Nome]       | Adaptação para IMPORT via DMC, com adição de
#                                          comentários inline para didática
# ==============================================================================
O procedimento SYSPROC.ADMIN_CMD é um procedimento armazenado (stored procedure) do 
IBM Db2 que permite executar comandos administrativos e utilitários do Db2 a partir de 
uma interface SQL, como o editor de SQL do IBM Db2 Data Management Console (DMC) ou 
outras ferramentas que utilizam conexões SQL (por exemplo, via JDBC). 
Ele é particularmente útil em ambientes onde você não tem acesso direto ao 
Db2 Command Line Processor (CLP) ou quando deseja executar comandos administrativos 
em um contexto de aplicação SQL, como no DMC.

Explicação sobre os parâmetros utilizados no IMPORT
-- Executa o comando IMPORT para carregar os dados do arquivo CSV na tabela MATRICULA.
-- O arquivo CSV deve estar no servidor Db2, no caminho /db2/MATRICULA.CSV.
-- OF DEL indica que o arquivo é um CSV delimitado.
-- MODIFIED BY CODEPAGE=1208 especifica codificação UTF-8.
-- MODIFIED BY COLDEL; define o delimitador de colunas como ponto e vírgula (;).
-- MODIFIED BY SKIPROWS=1 pula a primeira linha do CSV (assumindo que é um cabeçalho).
-- METHOD P mapeia as 15 colunas do CSV para as colunas da tabela na ordem especificada.
-- A lista de colunas usa nomes em minúsculas, conforme execução anterior bem-sucedida.
*/

CALL SYSPROC.ADMIN_CMD('
  IMPORT FROM "/db2/MATRICULA.CSV" 
  OF DEL 
  MODIFIED BY CODEPAGE=1208 COLDEL; 
  METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15)
  INSERT INTO adminDB.MATRICULA (
    chavematricula, codmatricula, ra, codcurso, serie, codturno, 
    codunidade, unidade, codturma, siglaturno, tipocurso, 
    datamatricula, coddisciplina, sigladisciplina, situacao
  )
');
-- Executa o comando RUNSTATS para atualizar as estatísticas da tabela MATRICULA.
-- Isso otimiza o desempenho de consultas futuras, calculando distribuições de dados e estatísticas de índices detalhadas.
CALL SYSPROC.ADMIN_CMD(
  'RUNSTATS ON TABLE adminDB.MATRICULA 
  WITH DISTRIBUTION 
  AND DETAILED INDEXES ALL'
);