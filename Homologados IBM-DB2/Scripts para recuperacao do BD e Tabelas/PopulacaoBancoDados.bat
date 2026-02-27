@echo off
REM ================================================================================
REM Cursos           :
REM Objetivo         : Carregar 137 mil registros de arquivos CSV para tabelas
REM                    no banco de dados DB2 usando o comando LOAD via CLP.
REM Data de criação  : 2023-10-27
REM Última alteração : 2025-07-19
REM SGBD E VERSÃO    : IBM DB2 Data Studio (Community Edition)
REM
REM SISTEMA OPERACIONAL COMPATÍVEL:
REM --------------------------------
REM - Windows
REM
REM RECURSOS NECESSÁRIOS:
REM ----------------------
REM - Cliente ou Servidor DB2 instalado e configurado.
REM - Privilégios `DBADM` ou `LOAD` no banco de dados DB2.
REM - Permissão de leitura nos arquivos CSV no sistema de arquivos.
REM - As tabelas de destino (AulaDB.CURSO, AulaDB.VALORCURSO, etc.)
REM   DEVEM EXISTIR no banco de dados DB2 com as colunas e tipos de dados corretos.
REM - Os arquivos CSV devem estar no diretório especificado (C:\DB2).
REM
REM Observação:
REM O comando LOAD é altamente eficiente para grandes volumes de dados.
REM Ele carrega os dados diretamente nas páginas da tabela.
REM
REM IMPORTANTE: Substitua os valores de DB_NAME, DB_USER e DB_PASS pelas suas
REM credenciais e nome do banco de dados.
REM ================================================================================

REM Configurações do Banco de Dados e Caminhos
SET DB_NAME=DB2TESTE
REM <-- Substitua pelo nome do seu banco de dados (ex: SAMPLE)
SET DB_USER=VITORINO
REM <-- Substitua pelo seu usuário DB2 (ex: db2admin)
SET DB_PASS=Vai@cassarFrog2025
REM <-- Substitua sua senha DB2
SET CSV_PATH=C:\DB2
REM Caminho onde seus arquivos CSV estão
SET LOG_PATH=C:\DB2\logs
REM Caminho para os arquivos de log e mensagens do LOAD

REM Criar diretório de logs se não existir
if not exist %LOG_PATH% mkdir %LOG_PATH%

echo.
echo ================================================================================
echo Iniciando o processo de carregamento de dados DB2 via LOAD
echo ================================================================================
echo.

REM Conectar ao banco de dados
echo Conectando ao banco de dados "%DB_NAME%" como usuario "%DB_USER%"...
db2 "connect to %DB_NAME% user %DB_USER% using %DB_PASS%"

REM %ERRORLEVEL% É uma variável de ambiente especial no Windows que armazena o código 
REM de saída do último comando executado.
REM NEQ NEQ é um operador de comparação que significa "Not Equal To" ou "Não É Igual A"
REM em português.

IF %ERRORLEVEL% NEQ 0 (
    echo ERRO: Falha ao conectar ao banco de dados. Verifique as credenciais e o nome do banco.
    goto :eof
)
echo Conexao bem-sucedida.
echo.

REM ================================================================================
REM Comandos LOAD para cada tabela
REM ================================================================================

REM CURSO (sem cabeçalho)
echo Carregando AulaDB.CURSO de "%CSV_PATH%\curso.csv"...
db2 "LOAD FROM \"%CSV_PATH%\curso.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7) MESSAGES \"%LOG_PATH%\curso_load_messages.log\" INSERT INTO AulaDB.CURSO (CODCURSO, SIGLACURSO, NOMECURSO, INTEGRALIZACAO, AUTORIZACAO, RECONHECIMENTO, NOTAREC)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.CURSO. Verifique "%LOG_PATH%\curso_load_messages.log".
) ELSE (
    echo AulaDB.CURSO carregado com sucesso.
)
echo.

REM VALORCURSO (sem cabeçalho)
echo Carregando AulaDB.VALORCURSO de "%CSV_PATH%\valorcurso.csv"...
db2 "LOAD FROM \"%CSV_PATH%\valorcurso.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5) MESSAGES \"%LOG_PATH%\valorcurso_load_messages.log\" INSERT INTO AulaDB.VALORCURSO (CODCURSO, SEMLETIVO, ANO, VALOR, MAJORACAO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.VALORCURSO. Verifique "%LOG_PATH%\valorcurso_load_messages.log".
) ELSE (
    echo AulaDB.VALORCURSO carregado com sucesso.
)
echo.

REM BOLSA (sem cabeçalho)
echo Carregando AulaDB.BOLSA de "%CSV_PATH%\bolsa.csv"...
db2 "LOAD FROM \"%CSV_PATH%\bolsa.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3) MESSAGES \"%LOG_PATH%\bolsa_load_messages.log\" INSERT INTO AulaDB.BOLSA (CODBOLSA, TIPOBOLSA, DESCONTO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.BOLSA. Verifique "%LOG_PATH%\bolsa_load_messages.log".
) ELSE (
    echo AulaDB.BOLSA carregado com sucesso.
)
echo.

REM DEPARTAMENTO (sem cabeçalho)
echo Carregando AulaDB.DEPARTAMENTO de "%CSV_PATH%\departamento.csv"...
db2 "LOAD FROM \"%CSV_PATH%\departamento.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4) MESSAGES \"%LOG_PATH%\departamento_load_messages.log\" INSERT INTO AulaDB.DEPARTAMENTO (CODDEPTO, NOMEDEPTO, CODFACULDADE, CODCOORDENADOR)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.DEPARTAMENTO. Verifique "%LOG_PATH%\departamento_load_messages.log".
) ELSE (
    echo AulaDB.DEPARTAMENTO carregado com sucesso.
)
echo.

REM UNIDADE (sem cabeçalho)
echo Carregando AulaDB.UNIDADE de "%CSV_PATH%\unidade.csv"...
db2 "LOAD FROM \"%CSV_PATH%\unidade.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2) MESSAGES \"%LOG_PATH%\unidade_load_messages.log\" INSERT INTO AulaDB.UNIDADE (CODUNIDADE, NOMEUNIDADE)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.UNIDADE. Verifique "%LOG_PATH%\unidade_load_messages.log".
) ELSE (
    echo AulaDB.UNIDADE carregado com sucesso.
)
echo.

REM FACULDADE (sem cabeçalho)
echo Carregando AulaDB.FACULDADE de "%CSV_PATH%\faculdade.csv"...
db2 "LOAD FROM \"%CSV_PATH%\faculdade.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5) MESSAGES \"%LOG_PATH%\faculdade_load_messages.log\" INSERT INTO AulaDB.FACULDADE (CODFACULDADE, SIGLAFACULDADE, NOMEFACULDADE, CODUNIDADE, ENDERECO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.FACULDADE. Verifique "%LOG_PATH%\faculdade_load_messages.log".
) ELSE (
    echo AulaDB.FACULDADE carregado com sucesso.
)
echo.

REM TITULACAO (sem cabeçalho)
echo Carregando AulaDB.TITULACAO de "%CSV_PATH%\titulacao.csv"...
db2 "LOAD FROM \"%CSV_PATH%\titulacao.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2) MESSAGES \"%LOG_PATH%\titulacao_load_messages.log\" INSERT INTO AulaDB.TITULACAO (CODTITULACAO, TITULACAO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.TITULACAO. Verifique "%LOG_PATH%\titulacao_load_messages.log".
) ELSE (
    echo AulaDB.TITULACAO carregado com sucesso.
)
echo.

REM PROFESSOR (sem cabeçalho)
echo Carregando AulaDB.PROFESSOR de "%CSV_PATH%\professor.csv"...
db2 "LOAD FROM \"%CSV_PATH%\professor.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7,8) MESSAGES \"%LOG_PATH%\professor_load_messages.log\" INSERT INTO AulaDB.PROFESSOR (CODPROFESSOR, NOMEPROF, DATNASC, CODGENERO, DATADMISSAO, CODTITULACAO, CODDEPTO,CODREGIME)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.PROFESSOR. Verifique "%LOG_PATH%\professor_load_messages.log".
) ELSE (
    echo AulaDB.PROFESSOR carregado com sucesso.
)
echo.

REM REGIMETRABALHO (sem cabeçalho)
echo Carregando AulaDB.REGIMETRABALHO de "%CSV_PATH%\regimetrabalho.csv"...
db2 "LOAD FROM \"%CSV_PATH%\regimetrabalho.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3) MESSAGES \"%LOG_PATH%\regimetrabalho_load_messages.log\" INSERT INTO AulaDB.REGIMETRABALHO (CODREGIME, REGIME, QTDEHORA)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.REGIMETRABALHO. Verifique "%LOG_PATH%\regimetrabalho_load_messages.log".
) ELSE (
    echo AulaDB.REGIMETRABALHO carregado com sucesso.
)
echo.

REM TIPOCURSO (sem cabeçalho)
echo Carregando AulaDB.TIPOCURSO de "%CSV_PATH%\tipocurso.csv"...
db2 "LOAD FROM \"%CSV_PATH%\tipocurso.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2) MESSAGES \"%LOG_PATH%\tipocurso_load_messages.log\" INSERT INTO AulaDB.TIPOCURSO (CODTIPOCURSO, TIPOCURSO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.TIPOCURSO. Verifique "%LOG_PATH%\tipocurso_load_messages.log".
) ELSE (
    echo AulaDB.TIPOCURSO carregado com sucesso.
)
echo.

REM PAGAMENTO (sem cabeçalho)
echo Carregando AulaDB.PAGAMENTO de "%CSV_PATH%\pagamento.csv"...
db2 "LOAD FROM \"%CSV_PATH%\pagamento.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7, 8) MESSAGES \"%LOG_PATH%\pagamento_load_messages.log\" INSERT INTO AulaDB.PAGAMENTO (CODPAGAMENTO, CODTIPOCURSO, CODTITULACAO, NIVEL, CODCARREIRA, VALORHORAAULA, HORAATIVIDADE, DSR)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.PAGAMENTO. Verifique "%LOG_PATH%\pagamento_load_messages.log".
) ELSE (
    echo AulaDB.PAGAMENTO carregado com sucesso.
)
echo.

REM DISCIPLINA (sem cabeçalho)
echo Carregando AulaDB.DISCIPLINA de "%CSV_PATH%\disciplina.csv"...
db2 "LOAD FROM \"%CSV_PATH%\disciplina.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6) MESSAGES \"%LOG_PATH%\disciplina_load_messages.log\" INSERT INTO AulaDB.DISCIPLINA (CODDISCIPLINA, CHAVEDISCIPLINA, CODCURSO, CODDEPTO, NOMEDISCIPLINA, SERIECURSO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.DISCIPLINA. Verifique "%LOG_PATH%\disciplina_load_messages.log".
) ELSE (
    echo AulaDB.DISCIPLINA carregado com sucesso.
)
echo.

REM MATRICULA (sem cabeçalho)
echo Carregando AulaDB.MATRICULA de "%CSV_PATH%\matricula.csv"...
db2 "LOAD FROM \"%CSV_PATH%\matricula.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15) MESSAGES \"%LOG_PATH%\matricula_load_messages.log\" INSERT INTO AulaDB.MATRICULA (chavematricula,codmatricula,ra,codcurso,serie,codturno,codunidade,unidade,codturma,siglaturno,tipocurso,datamatricula,coddisciplina,sigladisciplina,situacao)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.MATRICULA. Verifique "%LOG_PATH%\matricula_load_messages.log".
) ELSE (
    echo AulaDB.MATRICULA carregado com sucesso.
)
echo.

REM GENERO (sem cabeçalho)
echo Carregando AulaDB.GENERO de "%CSV_PATH%\genero.csv"...
db2 "LOAD FROM \"%CSV_PATH%\genero.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3) MESSAGES \"%LOG_PATH%\genero_load_messages.log\" INSERT INTO AulaDB.GENERO (CODGENERO, GENERO, DESCRICAO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.GENERO. Verifique "%LOG_PATH%\genero_load_messages.log".
) ELSE (
    echo AulaDB.GENERO carregado com sucesso.
)
echo.

REM ESTADOCIVIL (sem cabeçalho)
echo Carregando AulaDB.ESTADOCIVIL de "%CSV_PATH%\estadocivil.csv"...
db2 "LOAD FROM \"%CSV_PATH%\estadocivil.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2) MESSAGES \"%LOG_PATH%\estadocivil_load_messages.log\" INSERT INTO AulaDB.ESTADOCIVIL (CODECIVIL, ESTADOCIVIL)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.ESTADOCIVIL. Verifique "%LOG_PATH%\estadocivil_load_messages.log".
) ELSE (
    echo AulaDB.ESTADOCIVIL carregado com sucesso.
)
echo.

REM ALUNO (sem cabeçalho)
echo Carregando AulaDB.ALUNO de "%CSV_PATH%\aluno.csv"...
db2 "LOAD FROM \"%CSV_PATH%\aluno.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19) MESSAGES \"%LOG_PATH%\aluno_load_messages.log\" INSERT INTO AulaDB.ALUNO (RA, NOMEALUNO, CODCURSO, CODGENERO, CODECIVIL, DATANASC, LOGRADOURO, ENDERECO, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, UF, REGIAO, PAIS, CEP, EMAIL, TELEFONE, SITUACAO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.ALUNO. Verifique "%LOG_PATH%\aluno_load_messages.log".
) ELSE (
    echo AulaDB.ALUNO carregado com sucesso.
)
echo.

REM BOLSISTA (sem cabeçalho)
echo Carregando AulaDB.BOLSISTA de "%CSV_PATH%\bolsista.csv"...
db2 "LOAD FROM \"%CSV_PATH%\bolsista.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3) MESSAGES \"%LOG_PATH%\bolsista_load_messages.log\" INSERT INTO AulaDB.BOLSISTA (RA, CODCURSO, CODBOLSA)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.BOLSISTA. Verifique "%LOG_PATH%\bolsista_load_messages.log".
) ELSE (
    echo AulaDB.BOLSISTA carregado com sucesso.
)
echo.

REM BOLETIM (sem cabeçalho)
echo Carregando AulaDB.BOLETIM de "%CSV_PATH%\boletim.csv"...
db2 "LOAD FROM \"%CSV_PATH%\boletim.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10) MESSAGES \"%LOG_PATH%\boletim_load_messages.log\" INSERT INTO AulaDB.BOLETIM (CHAVEMATRICULA, CODMATRICULA, RA, CODCURSO, SERIE, CODDISCIPLINA, SIGLADISCIPLINA, NOTAN1, NOTAN2, NOTAAPS)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.BOLETIM. Verifique "%LOG_PATH%\boletim_load_messages.log".
) ELSE (
    echo AulaDB.BOLETIM carregado com sucesso.
)
echo.

REM GRADE (sem cabeçalho)
echo Carregando AulaDB.GRADE de "%CSV_PATH%\grade.csv"...
db2 "LOAD FROM \"%CSV_PATH%\grade.csv\" OF DEL MODIFIED BY CODEPAGE=1208 COLDEL; METHOD P (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17) MESSAGES \"%LOG_PATH%\grade_load_messages.log\" INSERT INTO AulaDB.GRADE (CODMATRICULA, CHAVEMATRICULA, UNIDADE, CODCOORDENADOR, SIGLACURSO, CODCURSO, SERIE, CODDISCIPLINA, ANOAGENDA, SEMLETIVO, SIGLADISCIPLINA, CODTURMA, SIGLATURNO, HORARIO, DIASEMANA, CODPROFESSOR, CODTITULACAO)"
IF %ERRORLEVEL% NEQ 0 (
    echo ERRO ao carregar AulaDB.GRADE. Verifique "%LOG_PATH%\grade_load_messages.log".
) ELSE (
    echo AulaDB.GRADE carregado com sucesso.
)
echo.

REM Finalizando a conexão DB2
echo Finalizando a conexao DB2...
db2 terminate
echo Conexao DB2 finalizada.
echo.

echo ================================================================================
echo Processo de carregamento de dados concluido.
echo Verifique os arquivos de log em "%LOG_PATH%" para detalhes.
echo ================================================================================
pause
