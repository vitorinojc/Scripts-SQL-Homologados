/*
A instrução import tem por objetivo disponibilizar em uma classe, de um determinado pacote, 
o acesso a demais classes que estejam em pacotes diferentes.
As classes abaixo sao necessárias para:
  estabelecer a conexão com um servidor de banco de dados;
  tratar eventuais erros que possa ocorrer
  */
import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.SQLException;
/**
  * @author Vitorino
 */
public class ConexaoBancoDadosSQL 
{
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
         try: Try verificar se os comandos que estão entre parentese
              apresentarão erros. Se sim transfere a execução para
              o bloco catch que trata e apresenta a(s) mensagem (ens) de
              erros correspondentes.
 */
            try (
                    Connection conexaoDB = DriverManager.getConnection(UrlConexao);) 
            {
            conexaoDB.close();
            }
        // Tratamento de erros e exibição das mensagens correspondentes.
        catch (SQLException e) 
            {
                e.printStackTrace();
            }
    }
}    