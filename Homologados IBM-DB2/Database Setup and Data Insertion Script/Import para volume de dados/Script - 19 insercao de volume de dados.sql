/* ==============================================================================
# Arquivo			: import_csv_dmc.sql
# Projeto			: Importação de Dados Corporativos
# Descrição			: Script para importar um arquivo CSV com dezenas de milhares de 
#					  linhas para uma tabela no IBM Db2, utilizando o comando IMPORT e 
#                     RUNSTATS via SYSPROC.ADMIN_CMD no Db2 Management Console (DMC) 
#					  versão 3.1.x
#			          Arquivo Origem: ALUNO.csv e Tabela Destino: AdminDB.ALUNO
# Autor				: [Seu Nome ou Nome da Equipe]
# Data de Criação	: 22/05/2025
# Versão			: 1.0.1
# Última Modificação: 18/08/2025
# Modificado por	: [Seu Nome]
# Direitos Autorais	: [Nome da Empresa ou Organização] © 2025
# Licença			: Proprietária
# Dependências		: IBM Db2 versão 12.1.1 e/ou superior, Db2 Management Console 3.1.x
# SGBD				: IBM Db2
# Versão do SGBD	: 12.1.1 e/ou posterior
# Plataforma(s) 
#					  Operacional(is): Windows, UNIX e Linux (RHEL 8.6 ou superior)
# Especificações de 
# Hardware			:
#    Processador(es): Intel Xeon Gold 6230 ou equivalente
#    Núcleos: 20
#    Memória: 64 GB RAM
# Notas:
#   - O comando IMPORT é usado para garantir a validação de constraints e índices 
#     durante a importação, sendo mais seguro para tabelas com muitas restrições, 
#     mas menos eficiente para grandes volumes de dados em comparação com o comando 
#     LOAD.
#   - O IMPORT valida automaticamente chaves primárias, chaves estrangeiras e outros 
#     constraints, eliminando a necessidade de executar SET INTEGRITY após a carga.
#   - No DMC 3.1.x, comandos administrativos como IMPORT e RUNSTATS devem ser 
#     executados via SYSPROC.ADMIN_CMD(), encapsulando o comando como uma string no 
#     SQL Editor.
#   - O parâmetro MESSAGES não é suportado pelo IMPORT no DMC. Erros e mensagens são 
#     exibidos diretamente na interface do SQL Editor.
#   - O DMC 3.1.x suporta quebras de linha no SQL Editor, facilitando a legibilidade 
#     e manutenção do script.

# ==================================================================================
# Histórico de Revisões:
# Data       | Versão | Autor            | Descrição da Modificação
# -----------|--------|------------------|------------------------------------------
# 22/05/2025 | 1.0.0  | [Seu Nome]       | Criação inicial do script para DMC 3.1.x com
#			 |        |                  | IMPORT
# 18/08/2025 | 1.0.1  | [Seu Nome]       | Adicionado SYSPROC.ADMIN_CMD para RUNSTATS
# =====================================================================================
*/

-- Início do script de importação para o DMC 3.1.x
-- O comando IMPORT é executado via SYSPROC.ADMIN_CMD no SQL Editor do DMC
CALL SYSPROC.ADMIN_CMD('
    IMPORT FROM ''/db2/ALUNO.CSV'' 
    OF DEL 
    MODIFIED BY CODEPAGE=1208 COLDEL; 
    METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19) 
    INSERT INTO AulaDB.ALUNO (
        ra, nomealuno, codcurso, codgenero, codecivil, datanasc, logradouro, 
        endereco, numero, complemento, bairro, cidade, uf, regiao, pais, cep, 
        email, telefone, situacao
    )
');

-- Comentários explicativos:
-- CALL SYSPROC.ADMIN_CMD: Executa comandos administrativos no DMC, como o IMPORT, 
--                         encapsulando o comando como uma string.
-- IMPORT: Carrega dados de um arquivo para a tabela, validando automaticamente 
--         constraints e índices, garantindo integridade imediata, but with maior 
--         custo computacional em comparação com LOAD.
-- FROM '/db2/ALUNO.CSV': Especifica o caminho do arquivo CSV no sistema de arquivos 
--                        do servidor Db2 (ajustado para um caminho relativo típico 
--                        em ambientes UNIX/Linux; para Windows, use formato como 
--                        'C:\DB2\ALUNO.CSV').
-- OF DEL: Indica que o arquivo é delimitado (valores separados por ponto e vírgula).
-- MODIFIED BY CODEPAGE=1208: Define a codificação como UTF-8 (1208 é o codepage do 
--                            Db2 para UTF-8).
-- COLDEL;: Especifica o delimitador de colunas como ponto e vírgula (;).
-- METHOD P (...): Mapeia as colunas do CSV (posições 1 a 19) para os campos da 
--                 tabela, na ordem especificada.
-- INSERT INTO AulaDB.ALUNO: Define a tabela de destino no schema AulaDB, com os 
--                           campos listados na ordem correspondente às colunas do CSV.
-- Nota: O parâmetro MESSAGES não é suportado pelo IMPORT no DMC. Erros e mensagens 
--       são exibidos diretamente na interface do SQL Editor.

-- Atualização de estatísticas
-- Após a importação de grandes volumes (ex.: 62.898 registros), as estatísticas da 
-- tabela podem estar desatualizadas, impactando a performance do otimizador.
CALL SYSPROC.ADMIN_CMD('
    RUNSTATS ON TABLE AulaDB.ALUNO WITH DISTRIBUTION AND DETAILED INDEXES ALL
');

-- Comentários:
-- CALL SYSPROC.ADMIN_CMD: Executa o comando RUNSTATS no DMC, encapsulando-o como 
--                         uma string.
-- RUNSTATS: Atualiza as estatísticas da tabela e índices, garantindo que o 
--           otimizador de consultas do Db2 escolha planos de execução eficientes.
-- WITH DISTRIBUTION AND DETAILED INDEXES ALL: Gera estatísticas completas, incluindo 
--                                            distribuição de dados e índices.