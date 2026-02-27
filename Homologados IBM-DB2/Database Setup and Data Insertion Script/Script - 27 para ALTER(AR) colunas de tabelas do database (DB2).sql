/*
   Cursos      : CST em Análise e Desenvolvimento de Sistemas
                 CST em Sistemas para Internet
                 BEL em Sistemas de Informação
                 BEL em Ciência da Computação
                 CST em BIG DATA
    Disciplina   : Banco de Dados
    Objetivo     : ALTERAR colunas das tabelas do Banco de dados.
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
--                Lembrar que os tipos de
-- dados ideais para PK e FK são numéricos.
ALTER TABLE AulaDB.GRADE ALTER COLUMN codcurso SET DATA TYPE INTEGER NOT NULL;

-- Slide 123: Alterando o tipo de dados de `NUMBER(5,2)` para `NUMBER`.
ALTER TABLE AulaDB.CURSO ALTER COLUMN notareconhecimento SET DATA TYPE DECIMAL(5,2) NOT NULL;

-- Slide 124: Alterando o tamanho de uma coluna tipo `VARCHAR2` de 50 para 60.
ALTER TABLE AulaDB.CURSO ALTER COLUMN nomecurso SET DATA TYPE VARCHAR(60) NOT NULL;

-- Slide 126: Alterando o nome da coluna `notareconhecimento` para `notarec`.
ALTER TABLE AulaDB.CURSO RENAME COLUMN notareconhecimento TO notarec;

-- Após alteração do nome, redefinir o tipo de dados da coluna.
ALTER TABLE AulaDB.CURSO ALTER COLUMN notarec SET DATA TYPE INTEGER NOT NULL;

-- Slide 125: Alterando o tamanho de uma coluna tipo `VARCHAR2` de 50 para 74.
ALTER TABLE AulaDB.DISCIPLINA ALTER COLUMN nomedisciplina SET DATA TYPE VARCHAR(74) NOT NULL;

-- Slide 128: Alterando o nome da coluna `acrondisciplina` para `sigladisciplina`.
ALTER TABLE AulaDB.MATRICULA RENAME COLUMN acrondisciplina TO sigladisciplina;

-- Após alteração do nome, redefinir o tipo de dados da coluna.
ALTER TABLE AulaDB.MATRICULA ALTER COLUMN sigladisciplina SET DATA TYPE VARCHAR(17) NOT NULL;

-- Slide 130: Acrescentar uma nova coluna à tabela `GENERO`.
ALTER TABLE AdminDB.GENERO 
ADD COLUMN descricao VARCHAR(200) NOT NULL DEFAULT 'N/A';

ALTER TABLE AulaDB.GENERO ALTER COLUMN descricao SET DATA TYPE VARCHAR(255);
-- Slide 131: Redefinir a chave primária na tabela `BOLETIM`.
-- Excluir a constraint de chave primária existente.
ALTER TABLE AulaDB.BOLETIM DROP PRIMARY KEY;

-- Recriar a constraint considerando a nova chave primária `chavematricula`.
ALTER TABLE AulaDB.BOLETIM ADD CONSTRAINT PK_BOLETIM_chavematricula PRIMARY KEY (chavematricula);

-- Alterar o nome da coluna `sexo` da tabela `ALUNO` para `codgenero`.
-- Considerando que a coluna sexo tem uma dependência com a tabela GENERO
-- CONSTRAINT FK_ALUNO_sexo FOREIGN KEY (sexo) REFERENCES AulaDB.GENERO(codgenero)
-- É necessário DROP(ar) esta dependência, renomear a coluna sexo e restabelecer a 
-- Dependênica
ALTER TABLE AulaDB.ALUNO DROP FOREIGN KEY FK_ALUNO_sexo;
ALTER TABLE AulaDB.ALUNO RENAME COLUMN sexo TO codgenero;
ALTER TABLE AulaDB.ALUNO ALTER COLUMN codgenero SET DATA TYPE INTEGER;
ALTER TABLE AulaDB.ALUNO ADD CONSTRAINT FK_ALUNO_codgenero	FOREIGN KEY (codgenero)
REFERENCES AulaDB.GENERO(codgenero);
-- Alterar o nome da coluna `idade` da tabela `ALUNO` para `datnasc`.
ALTER TABLE AulaDB.ALUNO RENAME COLUMN idade TO datanasc;

-- Alterando o tipo de dados da coluna `datnasc` da tabela `ALUNO` para `DATE`.
/* Primeiro, alterar para `VARCHAR(10)` para compatibilizar os dados existentes.
   No IBM DB2, não é possível alterar diretamente o tipo de uma coluna de SMALLINT 
   para DATE usando ALTER TABLE ... ALTER COLUMN ... SET DATA TYPE. 
   Isso ocorre porque os tipos de dados numéricos e de data têm formatos internos 
   diferentes e não são compatíveis para conversão direta
   
   Uma outra restrição a ser obedecida é quando uma coluna foi criada com status NOT NULL
   No IBM DB2, quando você altera o tipo de dados de uma coluna que tem a restrição 
   NOT NULL, é necessário definir um valor DEFAULT por algumas razões fundamentais:
	1)Garantia de Integridade: A restrição NOT NULL impede que a coluna contenha valores nulos. Se você muda o tipo de dados, pode haver incompatibilidades com os valores já existentes, e o banco precisa garantir que a coluna continue válida para todas as linhas.

	2)Conversão Segura: Dependendo do novo tipo de dados, alguns valores podem não ser 
	  convertidos automaticamente. Definir um valor DEFAULT ajuda a evitar erros 
	  inesperados ao realizar a conversão.

	3)Prevenção de Violação de Regras: Sem um valor padrão, qualquer tentativa de 
	  inserir um registro sem preencher essa coluna causaria um erro, pois a restrição 
	  NOT NULL continua ativa.

	4))Eficiência no Banco de Dados: Um valor DEFAULT pré-definido pode permitir que a 
	   alteração seja aplicada sem precisar atualizar todas as linhas existentes, 
	   tornando o processo mais eficiente.
*/	   
ALTER TABLE AulaDB.ALUNO ALTER COLUMN datanasc SET DATA TYPE VARCHAR(10);

-- Em seguida, alterar para `DATE`.
-- 1. Alterar o tipo da coluna
ALTER TABLE AdminDB.ALUNO
ALTER COLUMN datanasc SET DATA TYPE DATE;

-- 2. Definir NOT NULL
ALTER TABLE AdminDB.ALUNO
ALTER COLUMN datanasc SET NOT NULL;

-- 3. Definir valor padrão
ALTER TABLE AdminDB.ALUNO
ALTER COLUMN datanasc SET DEFAULT CURRENT DATE
/* Se a instrução acim apresentar o seguinte erro:
   A operação não foi executada porque a tabela está em um estado inválido para a 
   operação. Nome da tabela: "AULADB.ALUNO". Código de razão: "49".. SQLCODE=-20054, 
   SQLSTATE=55019, DRIVER=3.72.44
   O erro pode ocorrer por vários motivos, dentre eles: Existe alguma operação que não
   foi confirmada (commited) ou está pendente; ou existe um problema de Integridade
   referencial (PK ou FK)
   Para solucionar execute as seguintes instruções:
   SET INTEGRITY FOR AulaDB.ALUNO ALL IMMEDIATE UNCHECKED
   e logo após:
   REORG TABLE AulaDB.ALUNO
*/
-- Dropando o status de FOREIGN KEY da coluna 'estadocivil'
ALTER TABLE AdminDB.Aluno 
DROP FOREIGN KEY FK_ALUNO_estadocivil;

-- Alterando o nome e características da coluna `estadocivil` para estabelecer relacionamento com `ESTADOCIVIL`.
-- Alterando o nome.
ALTER TABLE AulaDB.ALUNO RENAME COLUMN estadocivil TO codecivil;

-- Alterando o tipo de dados de `CHAR` para `NUMBER`.
ALTER TABLE AulaDB.ALUNO ALTER COLUMN codecivil SET DATA TYPE INTEGER NOT NULL;

-- Adicionando a restrição de chave estrangeira.
ALTER TABLE AulaDB.ALUNO ADD CONSTRAINT FK_ALUNO_codecivil FOREIGN KEY (codecivil) REFERENCES AulaDB.ESTADOCIVIL (codecivil);

-- Ajustando a tabela `ESTADOCIVIL` para compatibilidade.
-- Remover a constraint de chave primária existente.
ALTER TABLE AulaDB.ESTADOCIVIL DROP PRIMARY KEY;

-- Alterar o tipo de dados de `codecivil` para `NUMBER`.
ALTER TABLE AulaDB.ESTADOCIVIL ALTER COLUMN codecivil SET DATA TYPE INTEGER NOT NULL;

-- Recriar a constraint de chave primária.
ALTER TABLE AulaDB.ESTADOCIVIL ADD CONSTRAINT PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil);

---
### Tratamento da tabela FACULDADE
-- Tratamento da tabela FACULDADE: Verificar se a tabela existe e recriá-la.
-- Para DB2, verificar a existência de uma tabela e dropar pode ser feito diretamente ou com um script mais robusto.
-- O exemplo abaixo é para DB2 e pode ser adaptado dependendo da versão e privilégios.
-- No DB2, para verificar a existência de uma tabela, pode-se consultar SYSCAT.TABLES.
-- Para um script simples, pode-se tentar o DROP e capturar o erro, ou usar um procedimento.
-- Abaixo, uma abordagem direta que tenta dropar, e se falhar (tabela não existe), o ALTER TABLE irá criar.
-- Em um ambiente de produção, é preferível uma verificação mais robusta.

DROP TABLE AulaDB.FACULDADE; -- Comentar ou remover esta linha se não tiver certeza do DROP
-- Recriando a tabela `FACULDADE` com as colunas na ordem desejada.
-- Note que esta estratégia foi necessário porque na tabela original não existia a 
-- coluna siglafaculdade. Como, exceto o MySQL, nenhum SGBD do mercado permite inserir
-- uma coluna na ordem desejada, necessário se faz DROP(ar) a tabela e recriá-la com
-- as colunas na ordem desejada.
CREATE TABLE AulaDB.FACULDADE (
    codfaculdade    INTEGER       NOT NULL,
    siglafaculdade  CHAR(3)       NOT NULL,
    nomefaculdade   VARCHAR(50)   NOT NULL,
    codunidade      INTEGER       NOT NULL,
    endereco        VARCHAR(60)   NOT NULL,
    CONSTRAINT PK_FACULDADE_codfaculdade PRIMARY KEY (codfaculdade),
    CONSTRAINT FK_FACULDADE_codunidade FOREIGN KEY (codunidade) REFERENCES AulaDB.UNIDADE (codunidade)
);


-- Alterar o tamanho da coluna `nomefaculdade` para 70.
ALTER TABLE AulaDB.FACULDADE ALTER COLUMN nomefaculdade SET DATA TYPE VARCHAR(70) NOT NULL;
ALTER TABLE AulaDB.FACULDADE ALTER COLUMN endereco SET DATA TYPE VARCHAR(80) NOT NULL;
ALTER TABLE AulaDB.FACULDADE ALTER COLUMN siglafaculdade SET DATA TYPE VARCHAR(4) NOT NULL;
---
### Renomeando tabelas
-- Alterar o nome da tabela `VALORHORAAULA` para `PAGAMENTO`  .
RENAME TABLE AulaDB.VALORHORAAULA TO PAGAMENTO;

---
### Vínculo entre REGIMETRABALHO e PROFESSOR
-- Estabelecer vínculo entre `REGIMETRABALHO` e `PROFESSOR`.
-- Adicionar a coluna `codregime`.
ALTER TABLE AulaDB.PROFESSOR ADD COLUMN codregime INTEGER NOT NULL   1;
ALTER TABLE AulaDB.PROFESSOR RENAME COLUMN datnasc TO datanasc;
-- Adicionar a constraint de chave estrangeira.
ALTER TABLE AulaDB.PROFESSOR ADD CONSTRAINT FK_PROFESSOR_codregime 
FOREIGN KEY (codregime)      REFERENCES AulaDB.REGIMETRABALHO (codregime);

---
### Correção de dados na tabela ALUNO
/*
	No processo de importação do arquivo CSV para a tabela ALUNO,por motivo de formatação
	de datas, o Oracle importou cerca de 50 mil linhas com data acrescidas de 100 anos
	Isto causava erros quanto tentavamos calcular a idade dos alunos.
    Esta discrepância foi identificada atraves da query

	SELECT TO_CHAR(a.DATANASC, 'DD/MM/YYYY') AS "Data de Nascimento"
    FROM AulaDB.ALUNO a;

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
UPDATE AulaDB.ALUNO
SET DATANASC = DATANASC - 100 YEARS -- DB2 utiliza diretamente a subtração de intervalos
WHERE DATANASC > CURRENT DATE;

---
### Correção de valores na tabela BOLETIM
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

-- Para DB2, podemos usar RAND() ou o gerador de números aleatórios de tabelas do sistema para simular.
-- Uma forma simples de gerar um número aleatório entre 0 e 1 no DB2 é usando RAND().
UPDATE AulaDB.BOLETIM
SET notaaps = RAND()
WHERE notaaps > 1;  -- Aqui você pode ajustar a condição para incluir o filtro necessário

-- Commit para efetivar a mudança
COMMIT;

---
### Adicionar colunas na tabela PAGAMENTO (antiga VALORHORAAULA)
-- Adicionar (ADD) colunas na tabela PAGAMENTO
-- Nesta situação, como a coluna valorhoraaula está na posição incorreta, vamos Primeiro
-- excluí-la para depois adicioná-la
-- Como, exceto o MySQL, nenhum SGBD do mercado permite inserir
-- uma coluna na ordem desejada, necessário se faz DROP(ar) a coluna e depois 
-- inseri-la na ordem desejada.
ALTER TABLE AulaDB.PAGAMENTO DROP COLUMN valorhoraula;
/* Toda vez que uma coluna e excluida em uma tabela no DB2 o mesmo entra no no modo 
   "Reorganização Pendente" e o DB2 proíbe operações de leitura ou gravação até que a 
   tabela seja reorganizada.
   A solução de contorno é a declaração abaixo, antes da instrução DDL ALTER
*/
-- Etapa 1: Reorganizar a tabela
CALL SYSPROC.ADMIN_CMD('REORG TABLE AULADB.PAGAMENTO');

-- Etapa 2: Atualizar estatísticas (opcional, mas recomendado)
CALL SYSPROC.ADMIN_CMD('RUNSTATS ON TABLE AULADB.PAGAMENTO');
-- Etapa 3: Alterações na estrutura da tabela PAGAMENTO
-- Note nas declarações ALTER abaixo que estamos inserindo novas colunas em uma
-- tabela existente. O DB2 não aceita a cláusula NOT NULL a não ser que acrescentemos
-- a cláusula DEFAULT com valores aderentes ao tipo de dados da coluna.
ALTER TABLE T_TERNOITE.PAGAMENTO
ADD COLUMN nivel INTEGER NOT NULL DEFAULT 1;

ALTER TABLE T_TERNOITE.PAGAMENTO
ADD COLUMN codcarreira INTEGER NOT NULL DEFAULT 0;

ALTER TABLE T_TERNOITE.PAGAMENTO
ADD COLUMN valorhoraula DECIMAL(6,2) NOT NULL DEFAULT 0.00;

ALTER TABLE T_TERNOITE.PAGAMENTO
ADD COLUMN horaatividade DECIMAL(6,2) NOT NULL DEFAULT 0.00;

ALTER TABLE T_TERNOITE.PAGAMENTO
ADD COLUMN DSR DECIMAL(8,2) NOT NULL DEFAULT 0.00;


--====================================================================================
O erro que você está enfrentando:

SQLCODE=-668, SQLSTATE=57007
Mensagem: Operação não permitida para o código de razão "7" na tabela "AULADB.FACULDADE".

Causa:
O SQLCODE -668, razão 7 significa que a tabela AULADB.FACULDADE foi marcada como “inoperante” ou “inutilizável” (inoperative) pelo DB2. Isso geralmente acontece depois de:

Um ALTER TABLE (como adicionar/remover colunas, alterar tipo de dados etc.)

Um erro durante a importação de dados

Uma falha de reinicialização ou problema de espaço em tablespace

Uso de LOAD com a opção NONRECOVERABLE

Quando isso ocorre, o DB2 bloqueia operações de DML (como INSERT, UPDATE, DELETE) até que a tabela seja reorganizada ou reativada.

✅ Solução:
Use o comando abaixo para reorganizar e reativar a tabela:

sql
Copiar
Editar
-- Etapa 1: Reorganizar a tabela
CALL SYSPROC.ADMIN_CMD('REORG TABLE AULADB.FACULDADE');

-- Etapa 2: Atualizar estatísticas (opcional, mas recomendado)
CALL SYSPROC.ADMIN_CMD('RUNSTATS ON TABLE AULADB.FACULDADE');