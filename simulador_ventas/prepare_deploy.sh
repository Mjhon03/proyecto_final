#!/bin/bash

# Script de preparación para despliegue
# Uso: ./prepare_deploy.sh

echo "🚀 Preparando Simulador de Ventas BigMart para Despliegue"
echo "==========================================================="
echo ""

# 1. Verificar archivos necesarios
echo "✓ Verificando archivos necesarios..."
FILES=("app.py" "requirements.txt" "Procfile" "runtime.txt" "modelo_ridge.pkl" "escalador.pkl" "columnas_modelo.pkl")
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "  ✓ $file encontrado"
    else
        echo "  ✗ ERROR: $file no encontrado"
        exit 1
    fi
done

echo ""
echo "✓ Todos los archivos necesarios están presentes"
echo ""

# 2. Inicializar Git si no existe
if [ ! -d ".git" ]; then
    echo "📁 Inicializando repositorio Git..."
    git init
    echo ""
fi

# 3. Agregar archivos
echo "📦 Agregando archivos al repositorio..."
git add .
echo ""

# 4. Hacer commit
echo "💾 Creando commit..."
git commit -m "Preparado para despliegue en Render/Railway" || echo "  (No hay cambios para commitear)"
echo ""

# 5. Instrucciones finales
echo "=========================================="
echo "✅ PREPARACIÓN COMPLETA"
echo "=========================================="
echo ""
echo "📋 PRÓXIMOS PASOS:"
echo ""
echo "1️⃣  Crear repositorio en GitHub:"
echo "    - Ve a: https://github.com/new"
echo "    - Nombre: simulador-ventas-bigmart"
echo "    - NO inicialices con README"
echo ""
echo "2️⃣  Conectar y subir el código:"
echo "    git remote add origin https://github.com/TU_USUARIO/simulador-ventas-bigmart.git"
echo "    git branch -M main"
echo "    git push -u origin main"
echo ""
echo "3️⃣  Desplegar en Render.com:"
echo "    - Ve a: https://render.com"
echo "    - Crea una cuenta (gratis)"
echo "    - New + → Web Service"
echo "    - Conecta tu repo de GitHub"
echo "    - Build Command: pip install -r requirements.txt"
echo "    - Start Command: gunicorn app:app"
echo "    - ¡Deploy!"
echo ""
echo "📖 Más detalles en: DESPLIEGUE.md"
echo ""

