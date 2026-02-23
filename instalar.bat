@echo off
chcp 65001 >nul
color 0a

echo.
echo ╔════════════════════════════════════════════════════════════════════════╗
echo ║                                                                        ║
echo ║       SISTEMA DE SUPERMERCADO - INSTALADOR AUTOMÁTICO                  ║
echo ║                                                                        ║
echo ╚════════════════════════════════════════════════════════════════════════╝
echo.

REM Verificar se Python está instalado
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo  ERRO: Python não foi encontrado!
    echo.
    echo Solução: Instale Python em https://www.python.org
    echo Importante: Marque "Add Python to PATH" durante a instalação
    echo.
    pause
    exit /b 1
)

echo ✅ Python encontrado!
echo.

REM Instalar dependências
echo ⏳ Instalando dependências (customtkinter, pillow)...
echo.
pip install -r requirements.txt

if %errorlevel% neq 0 (
    echo  ERRO ao instalar dependências!
    pause
    exit /b 1
)

echo.
echo  Dependências instaladas com sucesso!
echo.

REM Criar dados de teste
echo ⏳ Criando banco de dados e dados de teste...
echo.
python test_setup.py

if %errorlevel% neq 0 (
    echo.
    echo ⚠️  Aviso: Houve um erro ao criar dados de teste
    echo    Mas o programa pode continuar funcionando
    echo.
)

echo.
echo ╔════════════════════════════════════════════════════════════════════════╗
echo ║                                                                        ║
echo ║   INSTALAÇÃO CONCLUÍDA COM SUCESSO!                                  ║
echo ║                                                                        ║
echo ║  Iniciando o programa...                                               ║
echo ║                                                                        ║
echo ║  Credenciais de teste:                                                 ║
echo ║    Usuario: admin      Senha: admin123                                 ║
echo ║    Usuario: usuario1   Senha: senha123                                 ║
echo ║                                                                        ║
echo ╚════════════════════════════════════════════════════════════════════════╝
echo.

REM Iniciar o programa
timeout /t 3
python main.py

if %errorlevel% neq 0 (
    echo.
    echo  ERRO ao iniciar o programa!
    echo.
    pause
    exit /b 1
)
