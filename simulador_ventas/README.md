# 🛒 Simulador de Ventas BigMart

Aplicación web basada en Flask que utiliza Machine Learning (Ridge Regression) para predecir las ventas de productos en tiendas BigMart.

## 📁 Estructura del Proyecto

```
simulador_ventas/
├── app.py                    # Aplicación Flask principal
├── modelo_ridge.pkl          # Modelo entrenado
├── escalador.pkl             # Escalador MinMax
├── columnas_modelo.pkl       # Columnas del modelo
├── requirements.txt          # Dependencias de producción
├── Procfile                  # Comando para Render/Railway
├── runtime.txt               # Versión de Python
├── .gitignore               # Archivos a ignorar en Git
├── DESPLIEGUE.md            # Guía completa de despliegue
├── prepare_deploy.bat       # Script de preparación (Windows)
├── prepare_deploy.sh        # Script de preparación (Linux/Mac)
└── templates/
    └── index.html           # Interfaz web
```

## 🚀 Inicio Rápido

### Opción 1: Ejecución Local

```bash
# 1. Crear entorno virtual
python -m venv venv

# 2. Activar entorno
# Windows:
.\venv\Scripts\activate
# Mac/Linux:
source venv/bin/activate

# 3. Instalar dependencias
pip install -r requirements.txt

# 4. Ejecutar aplicación
python app.py

# 5. Abrir navegador en: http://127.0.0.1:5000
```

### Opción 2: Despliegue en Render.com (Gratis)

```bash
# 1. Preparar para despliegue
# Windows:
prepare_deploy.bat
# Mac/Linux:
chmod +x prepare_deploy.sh
./prepare_deploy.sh

# 2. Seguir las instrucciones en pantalla
# Ver DESPLIEGUE.md para pasos detallados
```

## 🔧 Tecnologías Utilizadas

- **Backend**: Flask 3.1.2
- **ML**: Scikit-learn 1.7.2 (Ridge Regression)
- **Datos**: Pandas 2.3.2, NumPy 2.1.3
- **Servidor**: Gunicorn 21.2.0
- **Frontend**: HTML5, Bootstrap 5.3

## 📊 Características

- ✅ Predicción de ventas en tiempo real
- ✅ Interfaz intuitiva y moderna
- ✅ Modelo pre-entrenado con datos BigMart
- ✅ Manejo de características categóricas y numéricas
- ✅ Escalado automático de datos
- ✅ Transformación logarítmica de predicciones

## 🌐 Despliegue Gratuito

El proyecto está optimizado para despliegue gratuito en:

1. **Render.com** ⭐ (Recomendado)
   - Completamente gratis
   - Despliegue automático
   - URL personalizada

2. **Railway.app**
   - $5 crédito mensual
   - Muy rápido
   - Auto-deploy

3. **PythonAnywhere**
   - Plan gratuito permanente
   - Especializado en Python

Ver **DESPLIEGUE.md** para instrucciones completas.

## 📝 Uso de la Aplicación

1. Ingresa los datos del producto:
   - ID (debe empezar con FD, DR o NC)
   - Peso, precio, visibilidad
   - Tipo y contenido de grasa

2. Configura los datos de la tienda:
   - Año de establecimiento
   - Tamaño (Small, Medium, High)
   - Ubicación (Tier 1, 2, 3)
   - Tipo de tienda

3. Haz clic en "Predecir Ventas"

4. Obtén la predicción en dólares

## 🧪 Ejemplo de Predicción

**Entrada:**
```
Item_Identifier: FDA15
Item_Weight: 9.30
Item_MRP: 249.80
Item_Visibility: 0.016
Item_Fat_Content: Low Fat
Item_Type: Dairy
Outlet_Type: Supermarket Type3
```

**Salida:**
```
Ventas Estimadas: $3,845.67
```

## 🛡️ Modificaciones para Producción

El código ha sido modificado para producción:

✅ Rutas de archivos compatibles con Linux/Windows
✅ Puerto configurable vía variable de entorno
✅ Host 0.0.0.0 para acceso externo
✅ Debug mode desactivado
✅ Dependencias optimizadas (sin TensorFlow innecesario)
✅ Servidor de producción (Gunicorn)

## 📞 Soporte

Si encuentras problemas:

1. Revisa los logs de la aplicación
2. Verifica que todos los archivos .pkl estén presentes
3. Confirma que las dependencias estén instaladas
4. Consulta DESPLIEGUE.md para troubleshooting

## 👥 Autores

Proyecto Final - Usama, Berrio, Cruz, Montoya, Sotelo

## 📄 Licencia

Este proyecto es de uso educativo.

---

**¿Listo para desplegar? 🚀**

1. Lee **DESPLIEGUE.md** para instrucciones completas
2. Ejecuta `prepare_deploy.bat` (Windows) o `prepare_deploy.sh` (Mac/Linux)
3. Sube a GitHub
4. Despliega en Render.com
5. ¡Comparte tu app! 🎉

