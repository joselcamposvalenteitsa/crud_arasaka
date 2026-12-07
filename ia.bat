@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

if exist "%~dp0manage.py" (
    set "PROYECTO=%~dp0"
) else if exist "%OneDrive%\Imágenes\TEC VALEDOR\JCVDAM1&PW\ProyectoDjango\crud_tiendaJCV\manage.py" (
    set "PROYECTO=%OneDrive%\Imágenes\TEC VALEDOR\JCVDAM1&PW\ProyectoDjango\crud_tiendaJCV"
) else (
    echo [ERROR] No se encontro la carpeta crud_tiendaJCV.
    pause
    exit /b
)

set "OUTPUT=%~dp0codigo_django.txt"
if exist "%OUTPUT%" del "%OUTPUT%"

echo Recopilando codigo fuente limpio de crud_tiendaJCV...

for /R "%PROYECTO%" %%f in (*.py *.html *.css *.js requirements.txt Procfile build.sh render.yaml) do (
    if exist "%%f" (
        if %%~zf gtr 0 (
            if /I not "%%~nxf"=="__init__.py" (
                set "RUTA=%%f"
                set "OMITIR=0"
                if /I not "!RUTA:\.git\=!"=="!RUTA!" set "OMITIR=1"
                if /I not "!RUTA:\venv\=!"=="!RUTA!" set "OMITIR=1"
                if /I not "!RUTA:\env\=!"=="!RUTA!" set "OMITIR=1"
                if /I not "!RUTA:\.venv\=!"=="!RUTA!" set "OMITIR=1"
                if /I not "!RUTA:\__pycache__\=!"=="!RUTA!" set "OMITIR=1"
                if /I not "!RUTA:\migrations\=!"=="!RUTA!" set "OMITIR=1"
                if /I not "!RUTA:\staticfiles\=!"=="!RUTA!" set "OMITIR=1"
                if /I "%%~xf"==".css" if /I not "%%~nf"=="!%%~nf:.min=!" set "OMITIR=1"
                if /I "%%~xf"==".js" if /I not "%%~nf"=="!%%~nf:.min=!" set "OMITIR=1"

                if "!OMITIR!"=="0" (
                    echo ================================================================== >> "%OUTPUT%"
                    echo Archivo: %%~nxf >> "%OUTPUT%"
                    echo Ruta: !RUTA! >> "%OUTPUT%"
                    echo ================================================================== >> "%OUTPUT%"
                    type "%%f" >> "%OUTPUT%"
                    echo. >> "%OUTPUT%"
                    echo. >> "%OUTPUT%"
                )
            )
        )
    )
)

echo Exportacion completa sin bloques vacios en:
echo "%OUTPUT%"
pause