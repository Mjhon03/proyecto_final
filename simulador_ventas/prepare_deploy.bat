@echo off
REM Script de preparación para despliegue (Windows)
REM Uso: prepare_deploy.bat

echo.
echo ========================================================
echo   Preparando Simulador de Ventas BigMart para Despliegue
echo ========================================================
echo.

REM 1. Verificar archivos necesarios
echo Verificando archivos necesarios...
if not exist "app.py" (
    echo   ERROR: app.py no encontrado
    exit /b 1
)
if not exist "requirements.txt" (
    echo   ERROR: requirements.txt no encontrado
    exit /b 1
)
if not exist "Procfile" (
    echo   ERROR: Procfile no encontrado
    exit /b 1
)
if not exist "modelo_ridge.pkl" (
    echo   ERROR: modelo_ridge.pkl no encontrado
    exit /b 1
)
echo   Todos los archivos necesarios estan presentes
echo.

REM 2. Inicializar Git si no existe
if not exist ".git" (
    echo Inicializando repositorio Git...
    git init
    echo.
)

REM 3. Agregar archivos
echo Agregando archivos al repositorio...
git add .
echo.

REM 4. Hacer commit
echo Creando commit...
git commit -m "Preparado para despliegue en Render/Railway"
echo.

REM 5. Instrucciones finales
echo ==========================================
echo   PREPARACION COMPLETA
echo ==========================================
echo.
echo PROXIMOS PASOS:
echo.
echo 1. Crear repositorio en GitHub:
echo    - Ve a: https://github.com/new
echo    - Nombre: simulador-ventas-bigmart
echo    - NO inicialices con README
echo.
echo 2. Conectar y subir el codigo:
echo    git remote add origin https://github.com/TU_USUARIO/simulador-ventas-bigmart.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo 3. Desplegar en Render.com:
echo    - Ve a: https://render.com
echo    - Crea una cuenta (gratis)
echo    - New + -^> Web Service
echo    - Conecta tu repo de GitHub
echo    - Build Command: pip install -r requirements.txt
echo    - Start Command: gunicorn app:app
echo    - Deploy!
echo.
echo Mas detalles en: DESPLIEGUE.md
echo.
pause

