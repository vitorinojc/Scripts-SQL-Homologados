:: O listener no Oracle é um processo que atua como um servidor de processos 
:: dedicado a receber e gerenciar conexões de clientes com o banco de dados Oracle.
:: Ele funciona como um "porteiro", ouvindo (daí o nome "listener") por 
:: solicitações de conexão e direcionando-as para a instância do banco de dados 
:: correta.
::==============================================================================
:: Por que precisamos iniciar o listener em cada sessão do Oracle SQL Developer?
:: No Oracle SQL Developer, o listener precisa estar ativo para que você possa 
:: se conectar ao banco de dados. Se o listener não estiver rodando, você não 
:: conseguirá estabelecer novas conexões com o banco de dados. No entanto, 
:: conexões já estabelecidas não são afetadas se o listener parar de funciona
::===============================================================================
:: Segue abaixo a sequencia de instruções para verificar, iniciar e parar o listener
:: É necessário iniciar o COMMAND (Terminal) como administrador para que o listener
:: tenha efeito.
::
:: Verificar o status do Listener
lsnrctl status

:: Iniciar o Listener
lsnrctl start

:: Parar o Listener
lsnrctl stop
