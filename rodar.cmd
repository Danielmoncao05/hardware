@echo off
rem Sobe o HospitalTech no Windows sem chamar o reflex.exe, que o Controle Inteligente de Aplicativos pode bloquear
rem ("Uma politica de Controle de Aplicativo bloqueou este arquivo"). Na primeira vez cria o .venv e instala as dependencias.
rem Uso: rodar.cmd            (desenvolvimento, http://localhost:3000)
rem      rodar.cmd --env prod (producao, mais rapido para navegar)
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo Criando o ambiente virtual .venv...
    python -m venv .venv || goto :erro
    ".venv\Scripts\python.exe" -m pip install --upgrade pip
    ".venv\Scripts\python.exe" -m pip install -r requirements.txt || goto :erro
)

".venv\Scripts\python.exe" -m reflex run %*
goto :eof

:erro
echo.
echo Nao foi possivel preparar o ambiente. Confira se o Python 3.11 ou mais novo esta instalado e no PATH.
exit /b 1
