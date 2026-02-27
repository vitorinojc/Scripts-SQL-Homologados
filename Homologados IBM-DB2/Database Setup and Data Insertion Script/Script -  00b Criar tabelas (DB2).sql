/**************************************************************************************
*SCRIPT                     : TableCreation_script.sql
* Autor do Script           : 
* Data de Criação           : 2025-07-03
* Data Última Alteração     : 2025-08-09
* SGBD                      : IBM DB2
* Versão do SGBD            : DB2 Community Edition v11.5
* Editor SQL                : Data Studio v4.14  ou DMC - Data Management Console 3.1.12
*
* Requisitos do Ambiente:
* Sistemas Operacionais     : Linux (Red Hat, SUSE), Windows Server, AIX
* Processador               : x86-64 (para Linux/Windows), POWER (para AIX)
* Núcleos Mínimos           : 2 CPUs virtuais
* Memória RAM Mínima        : 4 GB
* Espaço em Disco           : 2 GB para instalação + espaço adicional para dados
* Permissões Necessárias    : Conexão com o banco e permissão para criar e remover schemas e tabelas;
*                             Permissão SYSADM ou SYSCTRL
*
* Objetivo do Script:
*                             Criar o schema ADMINDB e todas as 19 tabelas necessárias para o banco de dados que dará suporte 
*                             às aulas de SQL ANSI/ISO e PL IBM-DB2. O script remove o schema existente (se vazio), recria-o 
*                             e define as tabelas com chaves primárias e estrangeiras, respeitando dependências para garantir 
*                             integridade referencial.
*
* Parâmetros de Entrada     : Nenhum
* Dependências              : Nenhum (o script é autônomo e idempotente, podendo ser 
*                             executado múltiplas vezes)
*
* Resultado Esperado        : Criação do schema ADMINDB e das 19 tabelas: UNIDADE, FACULDADE, CURSO, VALORCURSO, BOLSA, 
*                             TITULACAO, DEPARTAMENTO, PROFESSOR, REGIMETRABALHO, TIPOCURSO, PAGAMENTO, GENERO, ESTADOCIVIL, 
*                             DISCIPLINA, ALUNO, MATRICULA, BOLSISTA, BOLETIM e GRADE, com estruturas definidas e constraints aplicadas.
*
* Detalhes da Lógica:
*                             Começa removendo o schema ADMINDB com DROP SCHEMA RESTRICT 
*							  (apenas se vazio) e o recria com CREATE SCHEMA. 
*                             As tabelas são criadas em ordem que respeita as dependências
*							  de chaves estrangeiras, evitando erros de referência.
*                             
* Nota 01:-                   DROP SCHEMA RESTRICT: O comando DROP SCHEMA remove um 
*                              schema do banco de dados. A cláusula RESTRICT garante que
*							  o schema só seja removido se estiver vazio (sem objetos 
*							  como tabelas). 
*                             Isso previne erros acidentais e mantém a integridade, 
*                             lançando um erro se o schema contiver objetos.
*
*
*
* Nota 02:
*                             O script é idempotente: Pode ser executado múltiplas vezes sem causar erros ou perda de dados 
*                             (exceto a remoção inicial das tabelas).
*                             Ordem das tabelas: As tabelas são criadas em sequência que
*							  respeita as chaves estrangeiras (ex.: UNIDADE antes de 
                              FACULDADE, CURSO antes de DISCIPLINA e assim por diante).
**************************************************************************************/
-- Remove o schema ADMINDB apenas se estiver vazio (RESTRICT impede remoção se houver objetos restantes, evitando erros acidentais)
DROP SCHEMA ADMINDB RESTRICT;
-- Cria o schema ADMINDB como um namespace lógico para organizar as tabelas e outros objetos do banco de dados
CREATE SCHEMA ADMINDB;
-- Tabela UNIDADE: Exemplo de uso de DROP TABLE IF EXISTS para remover a tabela se existir, sem gerar erro caso contrário
DROP TABLE IF EXISTS ADMINDB.UNIDADE;
CREATE TABLE ADMINDB.UNIDADE (
    codunidade      INTEGER        NOT NULL,
    nomeunidade     VARCHAR(15)    NOT NULL,
    CONSTRAINT PK_UNIDADE_codunidade PRIMARY KEY (codunidade)
);
/* é necessário aqui uma observação sobre a definição da chave primária
   Na frase: CONSTRAINT PK_UNIDADE_codunidade PRIMARY KEY (codunidade)
             CONSTRAINT é o comando para definição de uma chave primária (PK) ou
			            chave estrangeira (FK)
			 PK_UNIDADE_codunidade é o nome da chave primária. é um mnemônico que
			 facilita a identificação da chave, vez que
			 PK refere-se ao tipo de chave, neste caso chave primária
			 UNIDADE refere-se a qual tabela pertence a chave primária
			 codunidade é a coluna selecionada para receber este status, isto é,
			 chave primária.
			 PRIMARY KEY é a definição da chave
*/
-- Tabela FACULDADE
DROP TABLE IF EXISTS ADMINDB.FACULDADE;
CREATE TABLE ADMINDB.FACULDADE (
    codfaculdade    INTEGER        NOT NULL,
    nomefaculdade   VARCHAR(50)    NOT NULL,
    codunidade      INTEGER        NOT NULL,
    endereco        VARCHAR(60)    NOT NULL,
    CONSTRAINT PK_FACULDADE_codfaculdade	PRIMARY KEY (codfaculdade),
    CONSTRAINT FK_FACULDADE_codunidade 		FOREIGN KEY (codunidade) REFERENCES ADMINDB.UNIDADE (codunidade)
);
/* é necessário aqui uma observação sobre a definição da chave estrangeira
   Na frase: CONSTRAINT FK_FACULDADE_codunidade FOREIGN KEY (codunidade) REFERENCES 
             ADMINDB.UNIDADE (codunidade)
             CONSTRAINT é o comando para definição de uma chave primária (PK) ou
			            chave estrangeira (FK - FOREIGN KEY)
			 FK_FACULDADE_codunidade é o nome da chave estrangeira. é um mnemônico que
			 facilita a identificação da chave, vez que FK refere-se ao tipo de chave,
			 neste caso chave estrangeira
			 FACULDADE refere-se a qual tabela pertence a chave estrangeira
			 codunidade é a coluna selecionada para receber este status, isto é,
			 chave estrangeira.
			 FOREIGN KEY é a definição da chave estrangeira
			 REFERENCES é o parâmetro para estabelecer a relação / associação entre
			 as tabelas: FACULDADE e UNIDADE
*/			
-- Tabela CURSO
DROP TABLE IF EXISTS ADMINDB.CURSO;
CREATE TABLE ADMINDB.CURSO (
    codcurso            INTEGER        NOT NULL,
    siglacurso          VARCHAR(10)    NOT NULL,
    nomecurso           VARCHAR(50)    NOT NULL,
    integralizacao      SMALLINT       NOT NULL,
    autorizacao         DATE           NOT NULL,
    reconhecimento      DATE,
    notareconhecimento  DECIMAL(5,2)   NOT NULL,
    CONSTRAINT PK_CURSO_codcurso PRIMARY KEY (codcurso)
);
-- Tabela VALORCURSO
DROP TABLE IF EXISTS ADMINDB.VALORCURSO;
CREATE TABLE ADMINDB.VALORCURSO (
    codcurso    INTEGER        NOT NULL,
    semletivo   SMALLINT       NOT NULL,
    ano         SMALLINT       NOT NULL,
    valor       DECIMAL(8,2)   NOT NULL,
    majoracao   DATE           NOT NULL,
    CONSTRAINT PK_VALORCURSO_codcurso PRIMARY KEY (codcurso, semletivo, ano),
    CONSTRAINT FK_VALORCURSO_codcurso FOREIGN KEY (codcurso) REFERENCES ADMINDB.CURSO (codcurso)
);
-- Tabela BOLSA
DROP TABLE IF EXISTS ADMINDB.BOLSA;
CREATE TABLE ADMINDB.BOLSA (
    codbolsa    INTEGER        NOT NULL,
    tipobolsa   VARCHAR(10)    NOT NULL,
    desconto    DECIMAL(3,2)   NOT NULL,
    CONSTRAINT PK_BOLSA_codbolsa PRIMARY KEY (codbolsa)
);
-- Tabela TITULACAO
DROP TABLE IF EXISTS ADMINDB.TITULACAO;
CREATE TABLE ADMINDB.TITULACAO (
    codtitulacao    INTEGER        NOT NULL,
    titulacao       VARCHAR(30)    NOT NULL,
    CONSTRAINT PK_TITULACAO_codtitulacao PRIMARY KEY (codtitulacao)
);
-- Tabela DEPARTAMENTO
DROP TABLE IF EXISTS ADMINDB.DEPARTAMENTO;
CREATE TABLE ADMINDB.DEPARTAMENTO (
    coddepto        INTEGER        NOT NULL,
    nomedepto       VARCHAR(50)    NOT NULL,
    codfaculdade    INTEGER        NOT NULL,
    codcoordenador  INTEGER        NOT NULL,
    CONSTRAINT PK_DEPARTAMENTO_coddepto 	PRIMARY KEY (coddepto),
    CONSTRAINT FK_DEPARTAMENTO_codfaculdade	FOREIGN KEY (codfaculdade) REFERENCES ADMINDB.FACULDADE (codfaculdade)
);
-- Tabela PROFESSOR
DROP TABLE IF EXISTS ADMINDB.PROFESSOR;
CREATE TABLE ADMINDB.PROFESSOR (
    codprofessor    INTEGER        NOT NULL,
    nomeprof        VARCHAR(40)    NOT NULL,
    datnasc         DATE           NOT NULL,
    codgenero       INTEGER        NOT NULL,
    datadmissao     DATE           NOT NULL,
    codtitulacao    INTEGER        NOT NULL,
    coddepto        INTEGER        NOT NULL,
    CONSTRAINT PK_PROFESSOR_codprofessor	PRIMARY KEY (codprofessor),
    CONSTRAINT FK_PROFESSOR_coddepto 		FOREIGN KEY (coddepto) 		REFERENCES ADMINDB.DEPARTAMENTO (coddepto),
    CONSTRAINT FK_PROFESSOR_codtitulacao 	FOREIGN KEY (codtitulacao)	REFERENCES ADMINDB.TITULACAO (codtitulacao)
);
-- Tabela REGIMETRABALHO
DROP TABLE IF EXISTS ADMINDB.REGIMETRABALHO;
CREATE TABLE ADMINDB.REGIMETRABALHO (
    codregime   INTEGER        NOT NULL,
    regime      VARCHAR(15)    NOT NULL,
    qtdehora    INTEGER        NOT NULL,
    CONSTRAINT PK_REGIMETRABALHO_codregime PRIMARY KEY (codregime)
);

-- Tabela TIPOCURSO
DROP TABLE IF EXISTS ADMINDB.TIPOCURSO;
CREATE TABLE ADMINDB.TIPOCURSO (
    codtipocurso    INTEGER        NOT NULL,
    tipocurso       VARCHAR(32)    NOT NULL,
    CONSTRAINT PK_TIPOCURSO_codtipocurso PRIMARY KEY (codtipocurso)
);
-- Tabela PAGAMENTO
DROP TABLE IF EXISTS ADMINDB.PAGAMENTO;
CREATE TABLE ADMINDB.PAGAMENTO (
    codpagamento    INTEGER        NOT NULL,
    codtipocurso    INTEGER        NOT NULL,
    codtitulacao    INTEGER        NOT NULL,
    valorhoraaula   DECIMAL(6,2)   NOT NULL,
    CONSTRAINT PK_PAGAMENTO_codpagamento PRIMARY KEY (codpagamento),
    CONSTRAINT FK_PAGAMENTO_codtipocurso FOREIGN KEY (codtipocurso) REFERENCES ADMINDB.TIPOCURSO (codtipocurso),
    CONSTRAINT FK_PAGAMENTO_codtitulacao FOREIGN KEY (codtitulacao) REFERENCES ADMINDB.TITULACAO (codtitulacao)
);
-- Tabela GENERO
DROP TABLE IF EXISTS ADMINDB.GENERO;
CREATE TABLE ADMINDB.GENERO (
    codgenero       SMALLINT       NOT NULL,
    genero          VARCHAR(70)    NOT NULL,
    CONSTRAINT PK_GENERO_codgenero PRIMARY KEY (codgenero)
);
-- Tabela ESTADOCIVIL
DROP TABLE IF EXISTS ADMINDB.ESTADOCIVIL;
CREATE TABLE ADMINDB.ESTADOCIVIL (
    codecivil       SMALLINT       NOT NULL,
    estadocivil     VARCHAR(10)    NOT NULL,
    CONSTRAINT PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil)
);
-- Tabela DISCIPLINA
DROP TABLE IF EXISTS ADMINDB.DISCIPLINA;
CREATE TABLE ADMINDB.DISCIPLINA (
    coddisciplina   INTEGER        NOT NULL,
    chavedisciplina VARCHAR(17)    NOT NULL,
    codcurso        INTEGER        NOT NULL,
    coddepto        INTEGER        NOT NULL,
    nomedisciplina  VARCHAR(50)    NOT NULL,
    seriecurso      SMALLINT       NOT NULL,
    CONSTRAINT PK_DISCIPLINA_coddisciplina	PRIMARY KEY (coddisciplina),
    CONSTRAINT FK_DISCIPLINA_codcurso 		FOREIGN KEY (codcurso) REFERENCES ADMINDB.CURSO (codcurso),
    CONSTRAINT FK_DISCIPLINA_coddepto 		FOREIGN KEY (coddepto) REFERENCES ADMINDB.DEPARTAMENTO (coddepto)
);
-- Tabela ALUNO
DROP TABLE IF EXISTS ADMINDB.ALUNO;
CREATE TABLE ADMINDB.ALUNO (
    ra          INTEGER         NOT NULL,
    nomealuno   VARCHAR(100)    NOT NULL,
    codcurso    INTEGER         NOT NULL,
    sexo        SMALLINT        NOT NULL,
    estadocivil SMALLINT        NOT NULL,
    idade       SMALLINT        NOT NULL,
    logradouro  VARCHAR(16),
    endereco    VARCHAR(100),
    numero      SMALLINT,
    complemento VARCHAR(100),
    bairro      VARCHAR(60),
    cidade      VARCHAR(40),
    uf          VARCHAR(3),
    regiao      VARCHAR(16),
    pais        CHAR(2),
    cep         CHAR(8),
    email       VARCHAR(60),
    telefone    VARCHAR(20),
    situacao    VARCHAR(11)     NOT NULL,
    CONSTRAINT PK_ALUNO_ra 			PRIMARY KEY (ra),
    CONSTRAINT FK_ALUNO_codcurso	FOREIGN KEY (codcurso)		REFERENCES ADMINDB.CURSO (codcurso),
    CONSTRAINT FK_ALUNO_sexo 		FOREIGN KEY (sexo) 			REFERENCES ADMINDB.GENERO (codgenero),
    CONSTRAINT FK_ALUNO_estadocivil FOREIGN KEY (estadocivil)	REFERENCES ADMINDB.ESTADOCIVIL (codecivil)
);
-- Tabela MATRICULA
DROP TABLE IF EXISTS ADMINDB.MATRICULA;
CREATE TABLE ADMINDB.MATRICULA (
    chavematricula  CHAR(15)        NOT NULL,
    codmatricula    CHAR(11)        NOT NULL,
    ra              INTEGER         NOT NULL,
    codcurso        INTEGER         NOT NULL,
    serie           SMALLINT        NOT NULL,
    codturno        SMALLINT        NOT NULL,
    codunidade      INTEGER         NOT NULL,
    unidade         VARCHAR(10)     NOT NULL,
    codturma        CHAR(7)         NOT NULL,
    siglaturno      CHAR(2)         NOT NULL,
    tipocurso       VARCHAR(12)     NOT NULL,
    datamatricula   DATE            NOT NULL,
    coddisciplina   INTEGER         NOT NULL,
    acrondisciplina VARCHAR(17)     NOT NULL,
    situacao        VARCHAR(11)     NOT NULL,
    CONSTRAINT PK_MATRICULA_chavematricula	PRIMARY KEY (chavematricula),
    CONSTRAINT FK_MATRICULA_codcurso 		FOREIGN KEY (codcurso) 		REFERENCES ADMINDB.CURSO (codcurso),
    CONSTRAINT FK_MATRICULA_coddisciplina 	FOREIGN KEY (coddisciplina)	REFERENCES ADMINDB.DISCIPLINA (coddisciplina),
    CONSTRAINT FK_MATRICULA_codunidade 		FOREIGN KEY (codunidade) 	REFERENCES ADMINDB.UNIDADE (codunidade)
);
-- Tabela BOLSISTA
DROP TABLE IF EXISTS ADMINDB.BOLSISTA;
CREATE TABLE ADMINDB.BOLSISTA (
    ra          INTEGER     NOT NULL,
    codcurso    INTEGER     NOT NULL,
    codbolsa    INTEGER     NOT NULL,
    CONSTRAINT PK_BOLSISTA_ra PRIMARY KEY (ra),
    CONSTRAINT FK_BOLSISTA_codcurso FOREIGN KEY (codcurso) REFERENCES ADMINDB.CURSO (codcurso),
    CONSTRAINT FK_BOLSISTA_codbolsa FOREIGN KEY (codbolsa) REFERENCES ADMINDB.BOLSA (codbolsa)
);
-- Tabela BOLETIM
DROP TABLE IF EXISTS ADMINDB.BOLETIM;
CREATE TABLE ADMINDB.BOLETIM (
    chavematricula  CHAR(15)        NOT NULL,
    codmatricula    CHAR(11)        NOT NULL,
    ra              INTEGER         NOT NULL,
    codcurso        INTEGER         NOT NULL,
    serie           SMALLINT        NOT NULL,
    coddisciplina   INTEGER         NOT NULL,
    sigladisciplina VARCHAR(17)     NOT NULL,
    notan1          DECIMAL(5,2),
    notan2          DECIMAL(5,2),
    notaaps         DECIMAL(5,2),
    CONSTRAINT PK_BOLETIM_codmatricula	PRIMARY KEY (codmatricula),
    CONSTRAINT FK_BOLETIM_codcurso 		FOREIGN KEY (codcurso) 		REFERENCES ADMINDB.CURSO (codcurso),
    CONSTRAINT FK_BOLETIM_coddisciplina FOREIGN KEY (coddisciplina)	REFERENCES ADMINDB.DISCIPLINA (coddisciplina)
);
-- Tabela GRADE
DROP TABLE IF EXISTS ADMINDB.GRADE;
CREATE TABLE ADMINDB.GRADE (
    codmatricula    CHAR(11)        NOT NULL,
    chavematricula  CHAR(15)        NOT NULL,
    unidade         VARCHAR(10)     NOT NULL,
    codcoordenador  INTEGER         NOT NULL,
    siglacurso      CHAR(6)         NOT NULL,
    codcurso        INTEGER         NOT NULL,
    serie           SMALLINT        NOT NULL,
    coddisciplina   INTEGER         NOT NULL,
    anoagenda       INTEGER         NOT NULL,
    semletivo       SMALLINT        NOT NULL,
    sigladisciplina VARCHAR(18)     NOT NULL,
    codturma        CHAR(7)         NOT NULL,
    siglaturno      CHAR(2)         NOT NULL,
    horario         CHAR(12)        NOT NULL,
    diasemana       VARCHAR(13)     NOT NULL,
    codprofessor    INTEGER         NOT NULL,
    codtitulacao    INTEGER         NOT NULL,
    CONSTRAINT PK_GRADE_chavematricula 	PRIMARY KEY (chavematricula),
    CONSTRAINT FK_GRADE_codcoordenador 	FOREIGN KEY (codcoordenador)	REFERENCES ADMINDB.PROFESSOR (codprofessor),
    CONSTRAINT FK_GRADE_coddisciplina 	FOREIGN KEY (coddisciplina) 	REFERENCES ADMINDB.DISCIPLINA (coddisciplina),
    CONSTRAINT FK_GRADE_codprofessor 	FOREIGN KEY (codprofessor) 		REFERENCES ADMINDB.PROFESSOR (codprofessor),
    CONSTRAINT FK_GRADE_codtitulacao 	FOREIGN KEY (codtitulacao) 		REFERENCES ADMINDB.TITULACAO (codtitulacao),
    CONSTRAINT FK_GRADE_codcurso 		FOREIGN KEY (codcurso) 			REFERENCES ADMINDB.CURSO (codcurso)
);
-- Confirma a transação, persistindo todas as alterações no banco de dados
COMMIT;