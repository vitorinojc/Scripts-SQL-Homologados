/* 
	Nome do Script			: drop_pdb_mypdb.sql
	Autor					: [Seu Nome Aqui]
	Data de Criação			: [Data de Criação Aqui]
	Data da Última Alteração: [Data da Última Alteração Aqui]
	Objetivo do Script		: Este script realiza a exclusão de um Pluggable 
							  Database (PDB) específico, chamado 'mypdb',incluindo
							  seus arquivos físicos no sistema. 
							  É uma ação destrutiva e deve ser executada com 
							  cautela.
	Consequências			: O PDB 'mypdb' será permanentemente removido do 
						      Container Database (CDB).
							  Todos os objetos, dados, e usuários específicos 
							  deste PDB serão excluídos.
							  Os arquivos físicos associados ao PDB ('datafiles', 
							  'redo logs`, etc.) serão apagados do sistema de 
							  arquivos.
	Recomendações 			: 1. Backup: Certifique-se de realizar um backup 
										 completo do PDB 'mypdb' e seus dados 
										 associados.
							  2. Verificar Dependências: 
							             Confirme que nenhum aplicativo ou serviço 
										 está em uso ou dependente do PDB a ser 
										 excluído.
							  3. Revisar o Escopo: 
							             Verifique se o PDB correto será excluído 
										 para evitar impactos não intencionais.
	SGBD Contemplado		: Oracle Database
	Versão do SGBD			: 12c ou superior (Arquitetura Multitenant)
	Plataforma Operacional	: Compatível com Linux, Unix e Windows
	Processador				: Qualquer processador compatível com o Oracle Database instalado
	Observações Complementares:
							  O script deve ser executado por um usuário com 
							  privilégios de SYSDBA.
							  Certifique-se de que o PDB está fechado antes de 
							  executar o comando 'DROP PLUGGABLE DATABASE`.
                              Esta operação é irreversível. Após a execução, os 
							  dados do PDB serão perdidos permanentemente.
*/
-- Início do script
-- Conectar ao CDB raiz
CONNECT sys@localhost:1521/XE AS SYSDBA;

-- Fechar o PDB antes de excluir
ALTER PLUGGABLE DATABASE mypdb CLOSE IMMEDIATE;

-- Excluir o PDB e os arquivos físicos
DROP PLUGGABLE DATABASE mypdb INCLUDING DATAFILES;

-- Garantir a remoção das tablespaces associadas (se necessário)
DROP TABLESPACE userdata INCLUDING CONTENTS AND DATAFILES CASCADE CONSTRAINTS;
ALTER SYSTEM CHECKPOINT;
ALTER SYSTEM SWITCH LOGFILE;
-- Garantir a remoção dos redo logs associados (se necessário)
ALTER DATABASE DROP LOGFILE GROUP 3;
ALTER DATABASE DROP LOGFILE GROUP 4;