/* FMU - Faculdades Metropolitanas Unidas
   Cursãos	:CST em Análise e Desenvolvimentão de Sistemas
             CST em Sistemas para Internet
			 BEL em Sistemas de Informação
			 BEL em Ciência da Computação
			 CST em BIG DATA
    Disciplina: Banco de Dados
    Objetivo  : Alterar nome, tipo de dados e classificação da coluna estadocivil
	            da tabela ALUNO
    Data: Segundo Semestre 2022
	      Revisado em Outubro/2023
	Requisitos para rodar este Script
	*
	1. Habilite o modo full-text na sua instancia do SQL Server
    *
    2. Copie e cole este Script na janela de consulta do SQL Server Management Studio e;
	*
	Habilite o modo SQLCMD no menu de consulta 
	*
    3. Configure as seguintes variáveis de ambiente para 
	   a)o caminho / local dos arquivos com os dados de origem (csv)
	   b)o nome do banco de dados destino
	   c)o nome do schema
===============================================================================================
Obs:
	Caso não saiba como habilitar o full-text e o SQLCMD, acesse no 
	Ambiente de Aprendizagem (Moodle) o documento:
	"Orientações para rodar o "Script - 000 para criacao e população 
	 do banco de dados e tabelas (SQL Server)"
================================================================================================		 
--*/
:setvar SqlSamplesSourceDataPath "C:\[BDFmuQuiNoite]\"
:setvar DatabaseName "[BDFmuQuiNoite]"
:setvar SchemaName   "tQuiNoite"
:setvar LangDefault  "us_english"
USE $(DatabaseName);
-- Alterar o nome da coluna estado civil para codecivil
EXEC sp_rename '$(SchemaName).ALUNO.estadocivil', 'codecivil', 'COLUMN';
-- Alterar o tipo de dados da coluna codecivil
ALTER TABLE $(SchemaName).ALUNO	ALTER COLUMN codecivil int not null;
/* É preciso alterar o tipo de dados da coluna codecivil da tabela estadocivil
   mas, como a tabela ESTADOCIVIL tem um vínculo com a TABELA ALUNO, é necessário
   quebrar este vinculo com a mudança do status de PK da coluna.
   A linha abaixo faz isto.
*/
ALTER TABLE $(SchemaName).ESTADOCIVIL DROP CONSTRAINT  PK_GENERO_codecivil;
-- Agora sim, podemos alterar o tipo de dados smallint para int
ALTER TABLE $(SchemaName).ESTADOCIVIL ALTER COLUMN codecivil int not null;
-- Na próxima linha alteramos o status da coluna codecivil para PK
ALTER TABLE $(SchemaName).ESTADOCIVIL ADD  CONSTRAINT  PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil);
/* Nas próximas três linhas, precisamos inserir a tupla '(1,'casado')' para resolvermos
   um problema de violação de FK
*/
INSERT INTO $(SchemaName).ESTADOCIVIL (codecivil, estadocivil)
VALUES 
(1,'casado');
-- Por fim, as duas últimas linhas alteram o status da coluna codecivil da tabela ALUNO
-- para FK
ALTER TABLE $(SchemaName).ALUNO			
ADD  CONSTRAINT	 FK_ALUNO_codecivil FOREIGN KEY (codecivil) REFERENCES $(SchemaName).ESTADOCIVIL (codecivil);
--Fim do Script