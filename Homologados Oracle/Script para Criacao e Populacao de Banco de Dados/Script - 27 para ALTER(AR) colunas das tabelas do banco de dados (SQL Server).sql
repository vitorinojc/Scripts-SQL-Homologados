/*
   Cursos      : CST em Análise e Desenvolvimento de Sistemas
                 CST em Sistemas para Internet
                 BEL em Sistemas de Informação
                 BEL em Ciência da Computação
                 CST em BIG DATA
    Disciplina   : Banco de Dados
    Objetivo     : ALTERAR colunas das tabelas do Banco de dados.
    Justificativa: Haverá situações onde, após a criação das tabelas, o DBA ou desenvolvedores precisarão alterar
                   nome das colunas; tipo de dados das colunas; dimensão das colunas e redefinição de chaves primárias
                   e chaves estrangeiras.
                   Embora a regra 9 (Regra da independência dos dados lógicos) das Doze Regras de Codd declare que:
                   "Usuários podem alterar o esquema do banco de dados sem precisar recriá-lo ou recriar os aplicativos
                    criados nele", é necessário aplicar estas alterações com muito cuidado, baseado na documentação do 
                    projeto do banco de dados, sob pena de impactar o funcionamento das aplicações.
    Data: Segundo Semestre 2023
*/

-- Slide 122: Alterando o tipo de dados de `CHAR(3)` para `NUMBER`. 
--                Lembrar que os tipos de
-- dados ideais para PK e FK são numéricos.
ALTER TABLE C##T_TERNOITE.GRADE MODIFY (codcurso NUMBER NOT NULL);

-- Slide 123: Alterando o tipo de dados de `NUMBER(5,2)` para `NUMBER`.
ALTER TABLE C##T_TERNOITE.CURSO MODIFY (notareconhecimento NUMBER NOT NULL);

-- Slide 124: Alterando o tamanho de uma coluna tipo `VARCHAR2` de 50 para 60.
ALTER TABLE C##T_TERNOITE.CURSO MODIFY (nomecurso VARCHAR2(60) NOT NULL);

-- Slide 126: Alterando o nome da coluna `notareconhecimento` para `notarec`.
ALTER TABLE C##T_TERNOITE.CURSO RENAME COLUMN notareconhecimento TO notarec;

-- Após alteração do nome, redefinir o tipo de dados da coluna.
ALTER TABLE C##T_TERNOITE.CURSO MODIFY (notarec NUMBER(5) NOT NULL);

-- Slide 125: Alterando o tamanho de uma coluna tipo `VARCHAR2` de 50 para 74.
ALTER TABLE C##T_TERNOITE.DISCIPLINA MODIFY (nomedisciplina VARCHAR2(74) NOT NULL);

-- Slide 128: Alterando o nome da coluna `acrondisciplina` para `sigladisciplina`.
ALTER TABLE C##T_TERNOITE.MATRICULA RENAME COLUMN acrondisciplina TO sigladisciplina;

-- Após alteração do nome, redefinir o tipo de dados da coluna.
ALTER TABLE C##T_TERNOITE.MATRICULA MODIFY (sigladisciplina VARCHAR2(17) NOT NULL);

-- Slide 130: Acrescentar uma nova coluna à tabela `GENERO`.
ALTER TABLE C##T_TERNOITE.GENERO ADD (descricao VARCHAR2(200) NOT NULL);

-- Slide 131: Redefinir a chave primária na tabela `BOLETIM`.
-- Excluir a constraint de chave primária existente.
ALTER TABLE C##T_TERNOITE.BOLETIM DROP CONSTRAINT PK_BOLETIM_codmatricula;

-- Recriar a constraint considerando a nova chave primária `chavematricula`.
ALTER TABLE C##T_TERNOITE.BOLETIM ADD CONSTRAINT PK_BOLETIM_chavematricula PRIMARY KEY (chavematricula);

-- Alterar o nome da coluna `sexo` da tabela `ALUNO` para `codgenero`.
ALTER TABLE C##T_TERNOITE.ALUNO RENAME COLUMN sexo TO codgenero;

-- Alterar o nome da coluna `idade` da tabela `ALUNO` para `datnasc`.
ALTER TABLE C##T_TERNOITE.ALUNO RENAME COLUMN idade TO datnasc;

-- Alterando o tipo de dados da coluna `datnasc` da tabela `ALUNO` para `DATE`.
-- Primeiro, alterar para `VARCHAR2(10)` para compatibilizar os dados existentes.
ALTER TABLE C##T_TERNOITE.ALUNO MODIFY (datnasc VARCHAR2(10) NOT NULL);

-- Em seguida, alterar para `DATE`.
ALTER TABLE C##T_TERNOITE.ALUNO MODIFY (datnasc DATE NOT NULL);

-- Alterando o nome e características da coluna `estadocivil` para estabelecer relacionamento com `ESTADOCIVIL`.
-- Alterando o nome.
ALTER TABLE C##T_TERNOITE.ALUNO RENAME COLUMN estadocivil TO codecivil;

-- Alterando o tipo de dados de `CHAR` para `NUMBER`.
ALTER TABLE C##T_TERNOITE.ALUNO MODIFY (codecivil NUMBER NOT NULL);

-- Adicionando a restrição de chave estrangeira.
ALTER TABLE C##T_TERNOITE.ALUNO ADD CONSTRAINT FK_ALUNO_codecivil FOREIGN KEY (codecivil) REFERENCES C##T_TERNOITE.ESTADOCIVIL (codecivil);

-- Ajustando a tabela `ESTADOCIVIL` para compatibilidade.
-- Remover a constraint de chave primária existente.
ALTER TABLE C##T_TERNOITE.ESTADOCIVIL DROP CONSTRAINT PK_ESTADOCIVIL_codecivil;

-- Alterar o tipo de dados de `codecivil` para `NUMBER`.
ALTER TABLE C##T_TERNOITE.ESTADOCIVIL MODIFY (codecivil NUMBER NOT NULL);

-- Recriar a constraint de chave primária.
ALTER TABLE C##T_TERNOITE.ESTADOCIVIL ADD CONSTRAINT PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil);

-- Tratamento da tabela FACULDADE: Verificar se a tabela existe e recriá-la.
DECLARE
    v_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_count FROM user_tables WHERE table_name = 'FACULDADE';
    IF v_count > 0 THEN
        EXECUTE IMMEDIATE 'DROP TABLE C##T_TERNOITE.FACULDADE CASCADE CONSTRAINTS';
    END IF;
END;
/

-- Recriando a tabela `FACULDADE` com as colunas na ordem desejada.
CREATE TABLE C##T_TERNOITE.FACULDADE (
    codfaculdade   NUMBER        NOT NULL,
    siglafaculdade CHAR(3)       NOT NULL,
    nomefaculdade  VARCHAR2(50)  NOT NULL,
    codunidade     NUMBER        NOT NULL,
    endereco       VARCHAR2(60)  NOT NULL,
    CONSTRAINT PK_FACULDADE_codfaculdade PRIMARY KEY (codfaculdade)
);

-- Alterar o tamanho da coluna `nomefaculdade` para 70.
ALTER TABLE C##T_TERNOITE.FACULDADE MODIFY (nomefaculdade VARCHAR2(70) NOT NULL);

-- Alterar o nome da tabela `PAGAMENTO` para `VALORHORAAULA`.
ALTER TABLE C##T_TERNOITE.PAGAMENTO RENAME TO VALORHORAAULA;

-- Estabelecer vínculo entre `REGIMETRABALHO` e `PROFESSOR`.
-- Adicionar a coluna `codregime`.
ALTER TABLE C##T_TERNOITE.PROFESSOR ADD (codregime NUMBER NOT NULL);

-- Adicionar a constraint de chave estrangeira.
ALTER TABLE C##T_TERNOITE.PROFESSOR ADD CONSTRAINT FK_PROFESSOR_codregime 
FOREIGN KEY (codregime) REFERENCES C##T_TERNOITE.REGIMETRABALHO (codregime);
/*
	No processo de importação do arquivo CSV para a tabela ALUNO,por motivo de formatação
	de datas, o Oracle importou cerca de 50 mil linhas com data acrescidas de 100 anos
	Isto causava erros quanto tentavamos calcular a idade dos alunos.
    Esta discrepância foi identificada atraves da query

	SELECT TO_CHAR(a.DATANASC, 'DD/MM/YYYY') AS "Data de Nascimento"
    FROM C##T_TERNOITE.ALUNO a;

	O script abaixo tem o objetivo de corrigir esta anomalia através da função
	DML UPDATE.
	A subtração de 1200 meses é equivalente a 100 anos, já que cada ano tem 12 
	meses. No Oracle, quando utilizamos a função ADD_MONTHS, os meses são a 
	unidade de medida para manipulação de datas.

	Como idenficamos que as datas estavam com 100 anos a mais, o uso de 
	ADD_MONTHS(DATANASC, -1200) subtrai 1200 meses, o que corresponde exatamente 
	a 100 anos. Isso corrige o erro que ocorreu durante a importação.

	Resumindo:

	12 meses = 1 ano
	1200 meses = 100 ano
*/
UPDATE C##T_TERNOITE.ALUNO
SET DATANASC = ADD_MONTHS(DATANASC, -1200)
WHERE DATANASC > SYSDATE;
/*
  Observou-se que a coluna notaaps da tabela BOLETIM,contém diversos valores maiores
  do que 1. Estes valores fazem que diversas médias dos alunos fiquem maiores do que 10
  Isto posto, precisamos corrigir estes valores para que fiquem restritos entre o e 1
  Para tanto, valor utilizar a função DML UPDATE para fazer os ajustes necessários.
  
  Explicação:

			A função DBMS_RANDOM.VALUE(0, 1): Essa função gera números decimais 
			aleatórios entre 0 e 1.
			A função UPDATE BOLETIM SET notaaps = DBMS_RANDOM.VALUE(0, 1): Atualiza
			a coluna notaaps com esses valores aleatórios.
			WHERE notaaps > 1: Isso limita a atualização apenas às linhas onde 
			notaaps é maior que 1, ajustando apenas valores inválidos.
*/

-- Atualiza os valores de notaaps para um valor aleatório entre 0 e 1
UPDATE boletim
SET notaaps = DBMS_RANDOM.VALUE(0, 1)
WHERE notaaps > 1;  -- Aqui você pode ajustar a condição para incluir o filtro necessário
-- Commit para efetivar a mudança
COMMIT;

-- Adicionar (ADD) colunas na tabela PAGAMENTO
-- Nesta situação, como a coluna valorhoraaula está na posição incorreta, vamos Primeiro
-- excluí-la para depois adicioná-la
ALTER TABLE C##T_TERNOITE.PAGAMENTO DROP COLUMN valorhoraula;
ALTER TABLE C##T_TERNOITE.PAGAMENTO ADD nivel NUMBER(3) NOT NULL;
ALTER TABLE C##T_TERNOITE.PAGAMENTO ADD codcarreira NUMBER(3) NOT NULL;
ALTER TABLE C##T_TERNOITE.PAGAMENTO ADD valorhoraula NUMBER(6,2) NOT NULL;
ALTER TABLE C##T_TERNOITE.PAGAMENTO ADD horaatividade NUMBER(6,2) NOT NULL;
ALTER TABLE C##T_TERNOITE.PAGAMENTO ADD DSR NUMBER(8,2) NOT NULL;