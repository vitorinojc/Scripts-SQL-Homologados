/*
	A instrução import tem por objetivo disponibilizar em uma classe, de um determinado pacote, 
	o acesso a demais classes que estejam em pacotes diferentes.
	As classes abaixo sao necessárias para:
	estabelecer a conexão com um servidor de banco de dados;
	enviar instruções SQL ao banco de dados
	permitir o FETCH(a transferencia do resultado de uma consulta para um CURSOR), 
	Entenda por CURSOR uma estrutura de dados (podendo ser um vetor ou ARRAY, no
	ambinto da memória). Este vetor ou array pode ser varrido com o método Next()
	  
	Neste exemplo utilizaremos, além do objeto Statement, utilizaremos, também, o objeto
	PreparedStatement, que tem o objetivo de enviar instruções SQL para o banco de dados e,
  
*/
import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;

/*
 *
 * @author Vitorino
 */
public class UpdateTableAluno 
{
    // Connect to your database.
    // Replace server name, username, and password with your credentials
    public static void main(String[] args) 
    {
/* UrlConexao é uma várivel do tipo string contendo os parametros para conexão dom
   o banco de dados
   "jdbc:sqlserver://yourserver.database.windows.net:PortNumber;"
    + "database=[Nome do Banco de Dados;"
    + "user={Nome do Usuario]@{Nome do Servidor];"
    + "password=[Senha de Acessa vinculada ao usuário];"
    + "encrypt=true;"
    + "trustServerCertificate=false;"
    + "loginTimeout=30;";       
Onde:
        jdbc:sqlserver        : faz parte da sintaxe  é default para a conexão;
        yourserver            : é o nome do servidor. Se não for especificado na instalação
                    o SQL Server considera o nome (volume) da máquina.
        .database.windows.net : faz parte da sintaxe, mas é opcional
        [Nome da Instância]   : é o nome da instância que está tentando acessar o SQL Server
                                se não for declarada, o SQL Server usará a instância default (SQLEXPRESS)
        PortNumber            : é o número da porta utilizada pelo SQL Server para conexão
        database              : Nome do Banco de dados que se deseja acessar
        user                  : Nome do usuário que tem direito de acessar o Banco de Dados
        password              : Senha do usuário que tem direito de acesso ao Banco de Dados
        encrypt               : Define se a a URL deve ser encripitada. É opcional
        trustServerCertificate: Também é opcional, quando utilizada deve-se ter certeza
                                de que o DBA ou SysOP efetivou a configuração
                                
                                Neste exemplo vamos utilizar apenas os parametros
                                essenciais, isto é: Nome do Servidor, Numero da
                                Porta, nome do Banco, Usuário e Senha.
        */        
        String UrlConexao ="jdbc:sqlserver://ACER\\SQLEXPRESS:1433;"
                          +"database=BancoDadosFMU20212;"
                          +"user=userDBaux;"
                          +"password=123456789;"
                          + "loginTimeout=30";                

/*      conexaoDB é uma váriavel do tipo Connection
        DriverManager: é uma classe responsável pela comunicação
                       om todos os drivers disponíveis
        getConnection: é um método estático que tem como parametro
                       a string UrlConexao. 
*/
        String updateQuery = "UPDATE [tManha].[ALUNO] " +
							 "SET nomealuno = ?, 
							  email = ? " +
                             "WHERE ra = ?";
/*
        Essa parte do código - três linhas acima, pode ser chamada de query SQL dinâmica.
		Isso porque a query é construída em tempo de execução, permitindo a inclusão de
		parâmetros e variáveis para definir os valores dos campos e as condições de 
		filtro.

		No caso específico do código fornecido, a consulta SQL é dinâmica porque utiliza
		placeholders (representados pelo caractere "?") para os valores que serão 
		definidos posteriormente. Esses valores podem ser fornecidos dinamicamente 
		durante a execução do programa, permitindo a flexibilidade de atualizar 
		diferentes registros com diferentes valores.

        O uso de consultas SQL dinâmicas é comum em situações em que os valores ou 
		condições da consulta podem variar com base em entradas do usuário, lógica de 
		negócios ou outros fatores. Isso permite que a consulta seja adaptada de 
		forma flexível de acordo com as necessidades do aplicativo ou do usuário.
					   
         try: Try verifica se os comandos que estão entre parentese
              apresentarão erros. Se sim transfere a execução para
              o bloco catch que trata e apresenta a(s) mensagem (ens) de
              erros correspondentes.
			  
 */

        try (Connection connection = DriverManager.getConnection(url, username, password);
             PreparedStatement statement = connection.prepareStatement(updateQuery)) 
				{

					// Definir os valores dos parâmetros para o UPDATE
					statement.setString(1, "Novo Nome do Aluno");
					statement.setString(2, "novoemail@example.com");
					statement.setInt(3, 12345); // RA do aluno a ser atualizado

					// Executar o comando UPDATE
					int rowsAffected = statement.executeUpdate();
					System.out.println("Número de linhas afetadas: " + rowsAffected);

				conexaoDB.close();
				}
        // Tratamento de erros e exibição das mensagens correspondentes.
        catch (SQLException e) 
            {
                e.printStackTrace();
            }
			finally 
			{
            /* Fechar a conexão e os recursos relacionados
			   Fechar uma conexão com o banco de dados após sua utilização é uma boa 
			   prática por diversos motivos:

				Liberação de recursos: Ao fechar a conexão, você libera recursos 
				importantes, como conexões de rede, buffers e bloqueios de transação.
				Isso garante que esses recursos estejam disponíveis para outras instâncias 
				do sistema.

				Gerenciamento de memória: Ao fechar a conexão, você permite que o 
				garbage collector do Java libere a memória associada a essa conexão e 
				aos objetos relacionados. Isso ajuda a evitar vazamentos de memória e 
				mantém o consumo de memória do aplicativo sob controle.

				Limites de conexão: A maioria dos bancos de dados tem um número máximo 
				de conexões simultâneas permitidas. Ao fechar as conexões quando não são
				mais necessárias, você libera essas conexões para outros usuários ou 
				processos. Isso é especialmente importante em sistemas com grande 
				volume de transações ou acesso concorrente ao banco de dados.

				Confiabilidade e consistência: Fechar a conexão garante que todas as 
				alterações feitas durante a transação sejam confirmadas ou revertidas 
				corretamente. Quando uma conexão é fechada, as transações ativas são 
				normalmente finalizadas, garantindo que os dados estejam em um estado 
				consistente.

				Segurança: Manter conexões de banco de dados abertas desnecessariamente
				pode expor o sistema a possíveis vulnerabilidades de segurança. 
				Fechar a conexão após o uso reduz o tempo em que o banco de dados 
				está exposto a possíveis ataques ou acessos não autorizados.
			*/	try {
					if (statement != null) 
						{
							statement.close();
						}
					if (connection != null) 
						{
							connection.close();
						}
					} 
				catch (SQLException e) 
					{
					/*
						O bloco catch entra em ação quando ocorre uma exceção (erro) 
						durante a execução do código no bloco TRY.

						No código Java, o bloco TRY é usado para envolver um trecho 
						de código que pode lançar uma exceção. 
						Se uma exceção ocorrer nesse trecho, o fluxo de execução do 
						programa é interrompido imediatamente e passado para o 
						bloco CATCH correspondente.

						O bloco CATCH é usado para capturar a exceção lançada e 
						fornecer um tratamento adequado para lidar com ela. 
						O bloco catch contém o código que será executado em resposta 
						à exceção, como exibir uma mensagem de erro, registrar 
						o erro em um log ou realizar alguma ação de recuperação.
					*/
					
						e.printStackTrace();
					}
			}
    }
}    