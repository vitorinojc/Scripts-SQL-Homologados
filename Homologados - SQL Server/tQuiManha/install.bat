rem criar diretorio / pasta / se ele (a) nao existir, o comando eh MD ou MDIR (Make directory).
Set _folder="c:\BDFmuTerNoite"
IF NOT EXIST %_folder% (
	md c:\BDFmuTerNoite
	echo diretorio criado
	pause
) ELSE (
    rd c:\BDFmuTerNoite /s /q
	md c:\BDFmuTerNoite
)
rem copiar o arquivo baixado para o diretorio ou pasta recem criado. COPY
Set _file1="Scripts para criacao e populacao de BD.rar"
Set _file2="Scripts para criacao e populacao de BD.7z"
Set _file3="Scripts para criacao e populacao de BD.zip"
IF  EXIST %_file1% (
    copy  %_file1% c:\BDFmuTerNoite /y )
IF  EXIST %_file2% (
	copy  %_file2% c:\BDFmuTerNoite /y )
IF EXIST  %_file3% (
	copy  %_file3% c:\BDFmuTerNoite /y )
rem ir e/ou desviar para o diretorio / pasta recem criado - CD change diretory
cd c:\BDFmuTerNoite
rem descompactar o arquivo ".rar" ou ".zip" ou "7zip"
rem se for arquivo "rar"
set /p numero=Digite o 1 para arquivos RAR,2 para arquivos 7zip ou 3 para arquivos WinZip:
IF %numero% == 1 (goto :winRar)
rem se for arquivo "winRar"
:winRar
"C:\Program Files\WinRAR\UnRar.exe" x -y -df "Scripts para criacao e populacao de BD.rar"
rem se for arquivo "7zip"
IF %numero% == 2 (goto :7zip)
:7zip
7z e "Scripts para criacao e populacao de BD.7z" -o"c:\BDFmuTerNoite" -y
rem se for arquivo "winzip"
IF %numero% == 3 (goto :WinZip)
:WinZip
tar -xf "Scripts para criacao e populacao de BD" c:\BDFmuTerNoite
:FIMBATCH