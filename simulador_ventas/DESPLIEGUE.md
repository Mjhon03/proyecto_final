# 🚀 Guía de Despliegue - Simulador de Ventas BigMart

## 📋 Opciones de Despliegue Gratuito

### **Opción 1: Render.com** (RECOMENDADA) ⭐

#### Pasos para Desplegar:

1. **Preparar el repositorio en GitHub**
   ```bash
   cd simulador_ventas
   git init
   git add .
   git commit -m "Initial commit - Simulador BigMart"
   ```

2. **Crear repositorio en GitHub**
   - Ve a [github.com](https://github.com) y crea un nuevo repositorio
   - Nombra el repositorio: `simulador-ventas-bigmart`
   - NO marques "Initialize with README"

3. **Subir el código**
   ```bash
   git remote add origin https://github.com/TU_USUARIO/simulador-ventas-bigmart.git
   git branch -M main
   git push -u origin main
   ```

4. **Desplegar en Render**
   - Ve a [render.com](https://render.com) y crea una cuenta (gratis)
   - Click en "New +" → "Web Service"
   - Conecta tu repositorio de GitHub
   - Configura:
     - **Name**: `simulador-ventas-bigmart`
     - **Region**: Oregon (US West) o Frankfurt (EU)
     - **Branch**: `main`
     - **Root Directory**: `./` (deja vacío si solo subes la carpeta simulador_ventas)
     - **Runtime**: `Python 3`
     - **Build Command**: `pip install -r requirements.txt`
     - **Start Command**: `gunicorn app:app`
     - **Plan**: Free

5. **¡Listo!** 🎉
   - Render te dará una URL tipo: `https://simulador-ventas-bigmart.onrender.com`
   - El primer despliegue tarda ~5-10 minutos

#### ⚠️ Notas Importantes:
- La app se "dormirá" después de 15 minutos sin uso
- Primera carga después de dormir: ~30-60 segundos
- Para mantenerla activa 24/7: usa servicios como [UptimeRobot](https://uptimerobot.com/) (gratis) para hacer ping cada 5 minutos

---

### **Opción 2: Railway.app**

1. **Preparar GitHub** (mismo proceso que Render)

2. **Desplegar en Railway**
   - Ve a [railway.app](https://railway.app)
   - Click "Start a New Project"
   - Selecciona "Deploy from GitHub repo"
   - Selecciona tu repositorio
   - Railway detectará automáticamente Python y Flask

3. **Configuración Automática**
   - Railway lee el `Procfile` automáticamente
   - Te da una URL tipo: `https://tu-proyecto.up.railway.app`

---

### **Opción 3: PythonAnywhere**

1. **Crear cuenta en PythonAnywhere**
   - Ve a [pythonanywhere.com](https://www.pythonanywhere.com)
   - Registra una cuenta gratuita

2. **Subir archivos**
   - Click "Files" → Sube todos los archivos de `simulador_ventas/`

3. **Crear Web App**
   - Click "Web" → "Add a new web app"
   - Selecciona "Flask"
   - Python 3.10

4. **Configurar**
   - Edita el archivo WSGI
   - Apunta al archivo `app.py`
   - Instala dependencias: `pip install -r requirements.txt`

---

## 🔧 Archivos Creados para el Despliegue

- ✅ `requirements.txt` - Dependencias optimizadas (solo las necesarias)
- ✅ `Procfile` - Comando para iniciar la app en Render/Railway
- ✅ `runtime.txt` - Versión de Python
- ✅ `app.py` - Modificado para usar rutas compatibles con Linux

---

## 🧪 Probar Localmente Antes de Desplegar

```bash
# Activar entorno virtual
.\venv\Scripts\activate  # Windows
source venv/bin/activate  # Mac/Linux

# Instalar dependencias de producción
cd simulador_ventas
pip install -r requirements.txt

# Probar con gunicorn (servidor de producción)
gunicorn app:app

# Abrir navegador en: http://127.0.0.1:8000
```

---

## 📊 Comparación de Plataformas

| Característica | Render | Railway | PythonAnywhere |
|----------------|--------|---------|----------------|
| Precio | Gratis | $5/mes crédito | Gratis |
| Facilidad | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ |
| Velocidad | Media | Rápida | Lenta |
| Dormir app | Sí (15 min) | No | No |
| Despliegue Auto | Sí | Sí | No |
| Límites | 750 hrs/mes | Crédito mensual | 100 seg CPU/día |

---

## 🎯 Recomendación Final

**Para este proyecto: USAR RENDER.COM**

**Razones:**
1. ✅ Totalmente gratis sin tarjeta de crédito
2. ✅ Despliegue automático desde GitHub
3. ✅ Soporta archivos grandes (.pkl)
4. ✅ Fácil de configurar
5. ✅ Buena velocidad

**Alternativa si Render no funciona:** Railway (aunque requiere tarjeta para verificación)

---

## 🆘 Problemas Comunes

### Error: "Application failed to start"
**Solución:** Verifica que `gunicorn` esté en `requirements.txt`

### Error: "Module not found"
**Solución:** Asegúrate que todas las dependencias estén en `requirements.txt`

### App muy lenta
**Solución:** Es normal en plan gratuito. Primera carga tarda más.

### Error con archivos .pkl
**Solución:** Asegúrate que los archivos `.pkl` estén en el repositorio Git

---

## 📞 Soporte

Si tienes problemas:
1. Revisa los logs en Render/Railway
2. Verifica que todos los archivos estén en GitHub
3. Prueba localmente con `gunicorn app:app`

---

**¡Éxito con tu despliegue! 🚀**

