@echo off
chcp 65001 >nul 2>&1
title WMS Bot — Almacen TEXCORP
cd /d "%~dp0"

:: Verificar que Python este instalado
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo  ERROR: Python no esta instalado o no esta en el PATH.
    echo  Descargalo de https://www.python.org/downloads/
    echo.
    pause
    exit /b 1
)

:: Crear venv si no existe
if not exist "venv\Scripts\python.exe" (
    echo  Creando entorno virtual...
    python -m venv venv
    if %errorlevel% neq 0 (
        echo  ERROR: No se pudo crear el entorno virtual.
        pause
        exit /b 1
    )
)

:: Activar venv
call venv\Scripts\activate.bat

:: Instalar dependencias si falta alguna
python -c "import win32com, requests, dotenv, pystray, PIL, flask" >nul 2>&1
if %errorlevel% neq 0 (
    echo  Instalando dependencias...
    pip install -r requirements.txt --quiet
    if %errorlevel% neq 0 (
        echo  ERROR: Fallo la instalacion de dependencias.
        pause
        exit /b 1
    )
    echo  Dependencias instaladas correctamente.
)

:: Verificar que exista .env
if not exist ".env" (
    echo.
    echo  ERROR: No se encontro el archivo .env con las credenciales.
    echo  Crea un archivo .env con SAP_USER, SAP_PASSWORD, GITHUB_TOKEN, etc.
    echo.
    pause
    exit /b 1
)

:: Verificar que exista sap_config.ini
if not exist "sap_config.ini" (
    echo.
    echo  ERROR: No se encontro sap_config.ini
    echo.
    pause
    exit /b 1
)

:: Lanzar la aplicacion (pythonw del venv = sin ventana de consola)
start "" venv\Scripts\pythonw.exe main.py
