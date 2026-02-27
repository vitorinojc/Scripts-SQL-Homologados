/* 
 * =====================================================================================
 * Query 07: Obter Informações sobre Tablespaces
 * 
 * O que são Tablespaces?
 * -------------------------------------------------------------------------------------
 * Um tablespace é uma unidade de armazenamento lógica no Oracle Database que permite
 * agrupar objetos de banco de dados, como tabelas e índices, para gerenciar o espaço
 * de armazenamento. Os tablespaces ajudam a organizar e a otimizar a utilização do
 * espaço no sistema de gerenciamento de banco de dados.
 * 
 * Objetivo da Query:
 * -------------------------------------------------------------------------------------
 * Esta query retorna informações sobre a configuração de gerenciamento de espaço dos
 * tablespaces no banco de dados. Ela fornece detalhes sobre como o espaço é alocado
 * para os segmentos, incluindo o tamanho inicial das extensões, o tamanho da próxima
 * extensão, o número mínimo e máximo de extensões, e o percentual de aumento para
 * as extensões. Valores NULL em algumas colunas podem indicar configurações específicas
 * do tablespace.
 * 
 * Resultado:
 * - TABLESPACE	: O nome do tablespace.
 * - INITIAL_EXT: 
				Descrição	: O tamanho da primeira extensão que é alocada para um segmento no tablespace.
			    Medida	 	: Normalmente, o valor está em bytes. Esse valor determina
							  o espaço inicial que será alocado para a primeira extensão 
							  de qualquer segmento criado nesse tablespace.
 * - NEXT_EXT	: 
				Descrição 	: O tamanho da próxima extensão a ser alocada para o 
							  segmento.
				Medida		: Também em bytes. Esse valor determina o tamanho da próxima
							  extensão que será alocada ao segmento quando mais espaço 
							  for necessário. Recebe o valor NULL se não aplicável.
 * - MIN_EXT	: 
				Descrição	: O número mínimo de extensões que podem ser alocadas para 
				              um segmento.
				Medida		: É um número inteiro. Este valor especifica quantas 
						      extensões devem estar sempre alocadas para o segmento, 
							  independentemente do uso.
 * - MAX_EXT	: 
				Descrição	: O número máximo de extensões que podem ser alocadas para 
							  um segmento.
				Medida		: Também é um número inteiro. Este valor especifica um 
							  limite superior para a quantidade de extensões que um 
							  segmento pode ter.
 * - PCT_INCREASE: O percentual de aumento do tamanho das extensões, NULL se não aplicável.
				Descrição	: O percentual de aumento do tamanho das extensões.
				Medida		: Um número percentual. Se o valor for, por exemplo, 50, 
							  isso significa que quando uma nova extensão é necessária,
							  o tamanho dessa extensão será 50% maior que o tamanho da 
							  extensão anterior. Por exemplo, se NEXT_EXT é 1000 bytes 
							  e PCT_INCREASE é 50, a próxima extensão será 1500 bytes.

							  Quando o valor de PCT_INCREASE é NULL, isso significa que
							  não há um percentual de aumento configurado para a 
							  alocação de extensões no tablespace. Isso pode indicar 
							  que o tablespace foi configurado para ter tamanhos fixos 
							  de extensões (ou seja, sempre a mesma quantidade de 
							  espaço para novas extensões) e não utiliza a lógica de 
							  aumento percentual.
 * =====================================================================================
 */
SELECT 
    TABLESPACE_NAME AS "Nome da Tablespace",   -- Nome do tablespace
    INITIAL_EXTENT 	AS "Extent inicial",       -- Tamanho da primeira extensão alocada 
											   -- (em bytes)
    NEXT_EXTENT 	AS "Próximo extent",       -- Tamanho da próxima extensão a ser 
											   -- alocada (em bytes)
    MIN_EXTENTS 	AS "Nr. minimo de extent", -- Número mínimo de extensões que podem
										       -- ser alocadas
    MAX_EXTENTS 	AS "Nr. máximo de extent", -- Número máximo de extensões que podem 
										       -- ser alocadas
    PCT_INCREASE                               -- Percentual de aumento do tamanho das 
											   -- extensões
FROM 
    DBA_TABLESPACES;                      -- View que contém informações sobre todos os tablespaces