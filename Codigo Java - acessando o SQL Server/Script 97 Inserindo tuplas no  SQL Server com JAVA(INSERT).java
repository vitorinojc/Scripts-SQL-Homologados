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
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class SQLDatabaseInsertTupla {

/*   Criando um string para estelecer a conexão com o banco de dados.
     Substitua as informações com o nome de seu servidor
     nome do banco de dados; nome do usuário com direito a acesso ao banco
	 e senha 
	 jdbc - Java Database Connectivity é um conjunto de classes e interfaces (API) escritas 
	 em Java que possibilitam o envio de instruções SQL para qualquer banco de dados relacional; 
	 Trata-se de uma API de baixo nível e base para API’s de alto nível; 
	 Uma vez carregado é como se o SQL fosse uma extensão do Java; 
	 Possibilita o uso de bancos de dados já instalados em sua máquina ou Servidor; 
	 Para cada banco de dados há um driver JDBC.
*/
 
    public static void main(String[] args) {
 /* UrlConexao é uma várivel do tipo string contendo os parametros para conexão dom
   o banco de dados
   "jdbc:sqlserver://yourserver.database.windows.net:PortNumber;"
    + "database=[Nome do Banco de Dados;"
    + "user={Nome do Usuario];"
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

 String UrlConexao =
                  "jdbc:sqlserver://ACER\\SQLEXPRESS:1433;"
                + "database=BancoDadosFMU20212;"
                + "user=userDBaux;"
                + "password=123456789;"
                + "loginTimeout=30";
/*      insertSQL é uma variárel tipo string que contem as instruções SQL reponsãvel pela
        inserção de tuplas em determinadas tabelas do banco de dados.
		Neste exemplo, temos uma processo estático, mas que poderá ser transformado em dinâmico, 
		pegando informações de um formulário e, na sequencia, construindo o string de inserção.
*/
        String insertCURSO = 
			 "INSERT INTO grp01.CURSO "
			+"(codcurso,siglacurso,nomecurso,integralizacao,autorizacao,"
			+"reconhecimento,notarec)"
			+"VALUES"
			+"(150,'MLE','CST em Machine Learnin',9,'17/02/18','17/02/21',4);";		

        ResultSet queryResult = null;

        try (
		// Estabelecendo a conexão com o banco de dados
		Connection conexaoDB = DriverManager.getConnection(UrlConexao);
                //Encaminhando instruções SQL para o banco de dados
		PreparedStatement prepsInsertCURSO = conexaoDB.prepareStatement(insertCURSO, Statement.RETURN_GENERATED_KEYS);) 
		{
		prepsInsertCURSO.execute();
		// Retrieve the generated key from the insert.
		queryResult = prepsInsertCURSO.getGeneratedKeys();

		// Imprimindo o ID da linha inserida.
		// getString é um método que recupera o valor do nome da coluna designada
		// na linha do objeto ResultSet
		while (queryResult.next()) 
		{
		System.out.println("Generated: " + queryResult.getString(1));
		}
                // Encerrando a conexão com o banco de dados e liberando recursos
                // Esta é uma boa pratica, principalmente em ambientes de alta concorrência.
                prepsInsertCURSO.close();
                queryResult.close();
                conexaoDB.close();
            }
        // Tratamento de erro e exibição da respectiva mensagem.
        catch (Exception e) 
	{
            e.printStackTrace();
        }
    }
}