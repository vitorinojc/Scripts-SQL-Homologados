/*
 * =====================================================================================
 * Nome do Script            : db2_Professor_Insert.sql
 * Autor do Script           : [Seu Nome ou Nome da Instituição]
 * Data de Criação           : 2025-07-03
 * Data da Última Alteração  : 2025-07-19
 * SGBD                      : IBM DB2
 * Versão do SGBD            : DB2 Community Edition (compatível com v11.5 e posteriores)
 * Ferramenta de Execução    : IBM Data Studio v4.1.4 (Community Edition)
 *
 * -------------------------------------------------------------------------------------
 * DESCRIÇÃO:
 * Este script insere múltiplos registros na tabela PROFESSOR com dados simulados.
 * O objetivo é restaurar ou popular a tabela PROFESSOR para resolver violações de
 * integridade referencial com a tabela GRADE, garantindo a existência dos professores
 * referenciados.
 *
 * Este script substitui a estrutura 'INSERT ALL ... SELECT * FROM DUAL' do Oracle,
 * utilizando a sintaxe nativa do DB2 para inserções múltiplas.
 *
 * -------------------------------------------------------------------------------------
 * DEPENDÊNCIAS E REQUISITOS:
 * - Sistema Operacional: Linux (RHEL/SLES), Windows Server, AIX
 * - Processador        : x86-64 (Linux/Windows) ou POWER (AIX)
 * - Memória Mínima     : 4 GB RAM
 * - Espaço em Disco    : 2 GB para instalação, + espaço adicional para dados
 * - Privilégios:
 *     - Conexão ativa com o banco de dados (CONNECT)
 *     - Permissão de escrita na tabela PROFESSOR
 *     - Para DBAs: DBADM ou SYSADM
 *
 * -------------------------------------------------------------------------------------
 * NOTAS:
 * - Certifique-se de que o valor do campo 'coddepto' (218) exista na tabela de 
 *   departamentos (ex: DEPTO) antes de executar este script.
 * - Esse script deve ser executado antes de inserções na tabela GRADE que fazem
 *   referência a professores inexistentes.
 * - Execute o script em uma transação controlada, se possível.
 * =====================================================================================
 */

-- Inserção de múltiplos professores na tabela PROFESSOR
INSERT INTO AulaDB.PROFESSOR (codprofessor, nomeprof, titulacao, coddepto)
VALUES
    (100002, 'Milton Nascimento Travessia',           'MESTRE',       218), -- Música Popular Brasileira
    (100084, 'Francisco Buarque de Holanda Geni',     'MESTRE',       218), -- Compositor e Dramaturgo
    (100098, 'Magali Costa Mauricio de Souza',        'MESTRE',       218), -- Personagem fictícia
    (100322, 'Maria Bhetania Carcara Veloso',         'MESTRE',       218), -- Homenagem combinada
    (100358, 'Caetano Vela Veloso Alegria Alegria',   'MESTRE',       218), -- Tropicalismo
    (100378, 'Gilberto Gil Procissão',                'MESTRE',       218), -- Músico e ex-ministro
    (100448, 'João Bossa Nova Gilberto',              'MESTRE',       218), -- Criador da Bossa Nova
    (100465, 'Thompson Brasileiro Jobim Sabia',       'MESTRE',       218), -- Maestro soberbo
    (100561, 'Geraldo Vandre Follow of Flowers',      'MESTRE',       218), -- Referência a "Pra não dizer"
    (100750, 'Eduardo Lobo do Canto Triste',          'MESTRE',       218), -- Homenagem a Edu Lobo
    (100751, 'Vinicius Poetinha de Moraes',           'ESPECIALISTA', 218), -- Poeta e diplomata
    (100752, 'Antonio Pecci Tokinho Filho',           'ESPECIALISTA', 218), -- Toquinho
    (100754, 'Elis Pimentinha Regina Carcara',        'MESTRE',       218), -- Intérprete marcante
    (100756, 'Dorival Maracangaia Caymmi',            'ESPECIALISTA', 218); -- Mestre dos mares e sambas

-- Fim do script
		