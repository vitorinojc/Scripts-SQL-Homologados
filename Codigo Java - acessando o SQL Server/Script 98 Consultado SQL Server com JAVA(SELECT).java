/*
  A instrução import tem por objetivo disponibilizar em uma classe, de um determinado 
  pacote, o acesso a demais classes que estejam em pacotes diferentes.
  As classes abaixo sao necessárias para:
  estabelecer a conexão com um servidor de banco de dados;
  enviar instruções SQL ao banco de dados
  permitir o FETCH(a transferencia do resultado de uma consulta para um CURSOR), 
  Entenda por CURSOR uma estrutura de dados (podendo ser um vetor ou ARRAY, no
  ambinto da memória). Este vetor ou array pode ser varrido com o método Next()
  
  Neste exemplo utilizaremos, além do objeto Statement, utilizaremos, também, o objeto
  Statement, que tem o objetivo de enviar instruções SQL para o banco de dados e,
  
*/
import java.io.Reader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.microsoft.sqlserver.jdbc.SQLServerDriver;

public class SQLDatabaseConnection {

/*   Conexão com seu banco de dados.
     Substitua as informações com o nome de seu servidor
     nome do banco de dados; nome do usuário com direito a acesso ao banco
	 e senha 
	 jdbc - Java Database Connectivity é um conjunto de classes e interfaces (API) 
	 escritas em Java que possibilitam o envio de instruções SQL para qualquer 
	 banco de dados relacional; 
	 Trata-se de uma API de baixo nível e base para API’s de alto nível; 
	 Uma vez carregado é como se o SQL fosse uma extensão do Java; 
	 Possibilita o uso de bancos de dados já instalados em sua máquina ou Servidor; 
	 Para cada banco de dados há um driver JDBC.
	 */
	
    public static void main(String[] args) {
        String conexaoUrl =
                "jdbc:sqlserver://ACER\\SQLEXPRESS:1433;"
                + "database=BancoDadosFMU20212;"
                + "user=userDBaux;"
                + "password=123456789;"
                + "loginTimeout=30";
        ResultSet queryResult = null;
        // O bloco try tem a função de verificar a existência de erros no conjunto de instruções
		// do bloco, caso ocorra o tratamento do erro é feito através do bloco catch
       
        try (
                Connection conexaoDB = DriverManager.getConnection(conexaoUrl);
                Statement executeQuery= conexaoDB.createStatement();) 
			{

				// Criando e executando uma Query.
				String querySql = 
				 "SELECT A.ra,  A.nomealuno, A.codcurso, C.nomecurso "
                                +"FROM grp01.ALUNO A INNER JOIN grp01.CURSO C "
                                +"ON C.codcurso = A.codcurso "        
                                +"WHERE C.codcurso=120";
			
				 // O metodo executeQuery do objeto statement executa a query(querySql)
				 // Atribuindo o resultado ao array queryResult
				 queryResult = executeQuery.executeQuery(querySql);

				// Exibindo os resultados da Query
				// o método next()permite varrer o ARRAY (queryResult) do primeiro ao último elemento (tupla)
				while (queryResult.next()) 
				{
					System.out.println(queryResult.getString(1) + " " + 
                                                           queryResult.getString(2) + " " + 
                                                           queryResult.getString(3) + " " + 
                                                           queryResult.getString(4));
				}
                // Encerrando a conexão com o banco de dados e liberando recursos
                // Esta é uma boa pratica, principalmente em ambientes de alta concorrência.
                executeQuery.close();
                queryResult.close();
                conexaoDB.close();
    
                        }
		// Tratamento de erro, caso ocorra no bloco try	
        catch (SQLException e) 
			{
				e.printStackTrace();
			}
    }
}