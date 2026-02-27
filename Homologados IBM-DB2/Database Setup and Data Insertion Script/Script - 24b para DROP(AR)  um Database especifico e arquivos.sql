/*
 * =====================================================================================
 * Nome do Script            : db2_Database_Deletion.sql
 * Autor do Script           : [Seu Nome/Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-19
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 *
 * Dependências:
 * - Sistemas
 *   Operacionais            : Linux (Red Hat Enterprise Linux, SUSE Linux Enterprise Server), Windows Server, AIX.
 * - Processador             : x86-64 (AMD64/Intel 64) para Linux/Windows, POWER para AIX.
 * - Número Mínimo de
 *   Núcleos                 : 2 CPUs virtuais.
 * - Memória RAM Mínima      : 4 GB.
 * - Espaço em Disco         : 2 GB para instalação e espaço adicional para dados.
 * - Privilégios             : Conexão com o banco de dados (connect) e privilégio 
                               DBADM ou SYSADM para executar o comando DROP DATABASE. 
							   O usuário da instância DB2 (instance owner)geralmente 
							   possui os privilégios necessários.
 *
 * O que é um DROP DATABASE	 : É um comando SQL usado para excluir completamente um banco
 *                             de dados de um sistema de gerenciamento de banco de dados 
                               DB2.
 *                             Isso significa que todos os dados, tabelas, índices,
 *                             tablespaces, logs de transação e estruturas associadas
 *                             ao banco de dados serão eliminados — sem volta.
 *
 * Objetivo do Script        : Este script realiza a exclusão completa de um banco de 
							   dados específico no IBM DB2, incluindo todos os seus 
							   dados e estruturas. 
							   É uma ação destrutiva e deve ser executada com extrema 
							   cautela.
 *
 * Consequências             : O banco de dados 'MYDB' (substitua pelo nome do seu DB) 
							   será permanentemente removido da instância DB2.
 * 							   Todos os objetos, dados e usuários específicos deste
 * 							   banco de dados serão excluídos.
 * 							   Os arquivos físicos associados ao banco de dados 
							   (armazenamento de dados, arquivos de log, etc.)serão 
							   apagados do sistema de arquivos.
 *
 * Recomendações             :  1. Backup: Certifique-se de realizar um backup completo
 *                                do banco de dados que será excluído e seus dados
 *                                associados.
 * 								2. Verificar Conexões: Confirme que não há conexões 
                                   ativas ao banco de dados a ser excluído.
 * 								   O comando DROP DATABASE falhará se existirem conexões
                                   ativas.
 * 								3. Revisar o Escopo: Verifique se o nome do banco de 
								   dados está correto para evitar impactos não 
								   intencionais.
 *
 * Observações Complementares: O script deve ser executado por um usuário com privilégios
 * 							   de DBADM ou SYSADM, como o proprietário da instância DB2.
 * 							   É crucial garantir que não haja conexões ativas ao banco 
							   de dados antes de executar o comando 'DROP DATABASE'.
 * 							   Esta operação é irreversível. Após a execução, os dados 
                               do banco de dados serão perdidos permanentemente.
 * =====================================================================================
 */

-- Início do script

-- Conecte-se à instância DB2. No DB2, não há um conceito de "CDB raiz" como no Oracle.
-- A conexão é feita na instância para gerenciar os bancos de dados.
-- Se você estiver usando o Data Studio, pode configurar a conexão diretamente lá.
-- Em um terminal de linha de comando (DB2 CLP), você se conecta à instância.
-- Exemplo para conectar via CLP: 
db2 connect to <ALIAS_DO_BANCO_DE_DADOS> user <USUARIO> using <SENHA>

-- Para dropar um banco de dados, é recomendável garantir que não haja conexões ativas.
-- Você pode forçar a desconexão de todos os usuários.
-- **SUBSTITUA 'MYDB' pelo nome real do banco de dados que você deseja excluir.**
-- Exemplo de comando para desativar o banco de dados e forçar aplicações:
db2 deactivate db MYDB;
db2 force applications all for database MYDB;

-- Excluir o banco de dados. Este comando remove permanentemente o banco de dados
-- e todos os seus arquivos físicos.
-- Certifique-se de que 'MYDB' é o nome correto do banco de dados a ser removido.
-- O comando `DROP DATABASE` é executado na instância e não dentro de um banco de dados específico.

-- Para executar via DB2 CLP (Command Line Processor):
db2 terminate
db2 drop database MYDB;

-- Se você estiver executando este script diretamente no IBM DB2 Data Studio,
-- certifique-se de que a conexão ativa esteja na instância (ou no banco de dados master, se aplicável,
-- embora para DROP DATABASE, geralmente é a instância).
-- O comando `DROP DATABASE` não requer uma conexão a um banco de dados específico,
-- mas sim que você esteja conectado à instância do DB2 com os privilégios adequados.

-- Não há equivalentes diretos para DROP TABLESPACE ou ALTER SYSTEM CHECKPOINT/SWITCH 
-- LOGFILE no contexto de exclusão de um banco de dados inteiro no DB2, pois DROP 
-- DATABASE já cuida de todos os objetos e arquivos associados.