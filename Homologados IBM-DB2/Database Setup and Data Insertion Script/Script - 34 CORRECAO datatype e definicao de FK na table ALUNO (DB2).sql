/* 
   Cursos  : CST em Análise e Desenvolvimento de Sistemas
             CST em Sistemas para Internet
             BEL em Sistemas de Informação
             BEL em Ciência da Computação
             CST em BIG DATA
    Disciplina: Banco de Dados
    Objetivo  : Alterar nome, tipo de dados e classificação da coluna estadocivil
                da tabela ALUNO
    Data	  : Segundo Semestre 2022
				Revisado em Outubro/2023
				Adaptado ao padrão Oracle em 2024
    Requisitos para rodar este Script
    *
    1. Selecione a conexão onde o script será executa.

*/

-- Definir variáveis
DECLARE
    v_schema_name VARCHAR2(30) := 'Schema_Name';  -- Nome do schema
    v_table_name  VARCHAR2(30) := 'Table Name';   -- Nome da tabela 
BEGIN
    -- Alterar o nome da coluna estado civil para codecivil
    EXECUTE IMMEDIATE 'ALTER TABLE ' || v_schema_name || '.' || v_table_name || ' RENAME COLUMN estadocivil TO codecivil';

    -- Alterar o tipo de dados da coluna codecivil
    EXECUTE IMMEDIATE 'ALTER TABLE ' || v_schema_name || '.' || v_table_name || ' MODIFY codecivil NUMBER NOT NULL';

    -- Remover a restrição de chave primária se existir
    BEGIN
        EXECUTE IMMEDIATE 'ALTER TABLE ' || v_schema_name || '.ESTADOCIVIL DROP CONSTRAINT PK_GENERO_codecivil';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -54000 THEN  -- Se não for erro de constraint não existente
                RAISE;
            END IF;
    END;

    -- Alterar o tipo de dados na tabela ESTADOCIVIL
    EXECUTE IMMEDIATE 'ALTER TABLE ' || v_schema_name || '.ESTADOCIVIL MODIFY codecivil NUMBER NOT NULL';

    -- Adicionar a restrição de chave primária
    EXECUTE IMMEDIATE 'ALTER TABLE ' || v_schema_name || '.ESTADOCIVIL ADD CONSTRAINT PK_ESTADOCIVIL_codecivil PRIMARY KEY (codecivil)';

    -- Inserir a tupla na tabela ESTADOCIVIL
    EXECUTE IMMEDIATE 'INSERT INTO ' || v_schema_name || '.ESTADOCIVIL (codecivil, estadocivil) VALUES (1, ''casado'')';

    -- Adicionar a chave estrangeira na tabela ALUNO
    EXECUTE IMMEDIATE 'ALTER TABLE ' || v_schema_name || '.' || v_table_name || ' ADD CONSTRAINT FK_ALUNO_codecivil FOREIGN KEY (codecivil) REFERENCES ' || v_schema_name || '.ESTADOCIVIL (codecivil)';

    DBMS_OUTPUT.PUT_LINE('Alterações realizadas com sucesso.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/
