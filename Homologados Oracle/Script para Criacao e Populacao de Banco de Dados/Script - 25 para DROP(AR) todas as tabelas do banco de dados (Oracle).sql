/* 
   Cursos	     : CST em Análise e Desenvolvimento de Sistemas
                   CST em Sistemas para Internet
			       BEL em Sistemas de Informação
			       BEL em Ciência da Computação
			       CST em BIG DATA
    Disciplina   : Banco de Dados
    Objetivo	 : DROP(AR) todas as tabela em um banco de dados no Oracle Database
    Data		 : 
	Justividativa: No Oracle Database é possível DROP[ar] toda as tabelas de um
	               esquema
				   Excluir apenas as tabelas (em vez de excluir o banco de dados, 
				   usuário ou schema completo) pode ser necessário em várias 
				   situações específicas, geralmente relacionadas a operações de 
				   manutenção, desenvolvimento, ou reestruturação de dados. 
				   Aqui estão alguns cenários comuns onde isso pode ocorrer:

						1. Manutenção ou Limpeza de Dados
						2. Ambiente de Desenvolvimento e Testes
						3. Atualizações e Migração de Dados
						4. Manutenção de Objetos Associados ao Schema
						5. Gerenciamento de Partições ou Arquivos Temporários
						6. Recuperação de Espaço no Banco de Dados
						7. Manutenção de Acesso e Permissões
						8. Renovação de Dados Sem Impactar o Sistema
						9. Problemas de Consistência ou Corrupção de Dados

				As linhas abaixo, contém conjunto de declarações proprietárias DOUBLE
				PL/SQL, portanto podem não 'rodar' em outros SGBD
--*/
BEGIN
   FOR t IN (SELECT table_name FROM user_tables) LOOP
      EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS';
   END LOOP;
END;
/
/*
	Explicação do código acima:
	
	user_tables: A view user_tables contém todas as tabelas que pertencem ao 
	usuário atual (schema atual). O script percorre todas as tabelas do schema e 
	gera dinamicamente os comandos DROP TABLE.

	EXECUTE IMMEDIATE: Esse comando executa dinamicamente a instrução SQL gerada.

	CASCADE CONSTRAINTS: Essa cláusula garante que quaisquer restrições 
	(constraints) como chaves estrangeiras associadas à tabela também sejam removidas, evitando erros de integridade referencial.
	
	Observações:
		Permissões: Para rodar este script, o usuário precisa ter permissão para 
		excluir todas as tabelas do schema. Se o usuário não tiver privilégios 
		suficientes, ele pode encontrar erros de permissão 
		(como o erro ORA-01031: insufficient privileges).

		Outros objetos: Esse script só exclui tabelas. Se houver outros objetos 
		no schema (como views, índices, triggers, etc.), eles não serão excluídos. Para excluir todos os objetos de um schema, você precisaria de scripts adicionais para cada tipo de objeto.
		Execução no SQL Developer: Esse script pode ser executado diretamente no 
		Oracle SQL Developer, basta copiar e colar o código na interface de 
		execução de comandos.

*/
