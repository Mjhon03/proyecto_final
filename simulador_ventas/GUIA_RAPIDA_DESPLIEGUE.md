# 📋 GUÍA RÁPIDA DE DESPLIEGUE

## 🎯 OPCIÓN RECOMENDADA: RENDER.COM

### ✅ Ventajas
- ✅ **100% GRATIS** (sin tarjeta de crédito)
- ✅ Despliegue automático desde GitHub
- ✅ URL personalizada (tu-app.onrender.com)
- ✅ SSL/HTTPS gratis incluido
- ✅ Fácil de configurar (5 minutos)

### ⏱️ Tiempo estimado: 10-15 minutos

---

## 🚀 PASOS PARA DESPLEGAR

### PASO 1: Subir a GitHub (5 minutos)

```bash
# Navegar a la carpeta del simulador
cd simulador_ventas

# Inicializar Git
git init

# Agregar archivos
git add .

# Hacer commit
git commit -m "Simulador de ventas BigMart"

# Ir a GitHub y crear repositorio
# 👉 https://github.com/new
# Nombre: simulador-ventas-bigmart
# ⚠️ NO marques "Initialize with README"

# Conectar y subir
git remote add origin https://github.com/TU_USUARIO/simulador-ventas-bigmart.git
git branch -M main
git push -u origin main
```

**✅ Listo! Tu código está en GitHub**

---

### PASO 2: Desplegar en Render (5 minutos)

1. **Crear cuenta en Render**
   - 👉 Ve a: https://render.com
   - Click "Get Started" o "Sign Up"
   - Usa tu cuenta de GitHub para registrarte (más fácil)

2. **Conectar GitHub**
   - Click en "New +" (arriba derecha)
   - Selecciona "Web Service"
   - Click "Connect GitHub"
   - Busca tu repositorio: `simulador-ventas-bigmart`
   - Click "Connect"

3. **Configurar el servicio**
   
   Llena los campos así:

   | Campo | Valor |
   |-------|-------|
   | **Name** | `simulador-ventas-bigmart` |
   | **Region** | `Oregon (US West)` o el más cercano |
   | **Branch** | `main` |
   | **Root Directory** | (dejar vacío) |
   | **Runtime** | `Python 3` |
   | **Build Command** | `pip install -r requirements.txt` |
   | **Start Command** | `gunicorn app:app` |

4. **Seleccionar plan**
   - Selecciona: **"Free"** (es gratis para siempre)

5. **Desplegar**
   - Click en "Create Web Service"
   - ⏳ Espera 5-10 minutos (primera vez)

6. **🎉 ¡LISTO!**
   - Render te dará una URL: `https://simulador-ventas-bigmart.onrender.com`
   - Click en la URL para ver tu app funcionando

---

## 📱 USAR LA APLICACIÓN

Una vez desplegada:

1. Abre la URL que te dio Render
2. Llena el formulario con datos de prueba
3. Click en "Predecir Ventas"
4. ¡Ve el resultado!

### Ejemplo de datos para probar:

```
ID Producto: FDA15
Peso: 9.30
Precio MRP: 249.80
Visibilidad: 0.016
Contenido Grasa: Low Fat
Categoría: Dairy
Año Establecimiento: 1999
Tamaño Tienda: Medium
Ubicación: Tier 1
Tipo Tienda: Supermarket Type3
```

**Resultado esperado:** ~$3,000 - $4,000

---

## ⚠️ IMPORTANTE: App en modo "Sleep"

Tu app GRATIS en Render se "duerme" después de 15 minutos sin uso.

**¿Qué significa?**
- Primera visita después de dormir: tarda ~30-60 segundos en cargar
- Después de eso: funciona normal

**Solución para mantenerla activa 24/7:**
1. Usa UptimeRobot (gratis): https://uptimerobot.com
2. Crea un monitor que haga "ping" cada 5 minutos
3. Tu app nunca se dormirá

---

## 🔄 ACTUALIZAR LA APP

Cuando hagas cambios al código:

```bash
cd simulador_ventas

# Hacer cambios en app.py o templates/index.html

git add .
git commit -m "Descripción de cambios"
git push

# ⚡ Render detecta el cambio y redespliega automáticamente
```

---

## 🐛 SOLUCIÓN DE PROBLEMAS

### ❌ Error: "Application failed to start"

**Solución:**
1. Ve a Render → tu servicio → "Logs"
2. Lee el error específico
3. Usualmente es por dependencia faltante

### ❌ Error: "Module not found"

**Solución:**
```bash
# Verifica que requirements.txt tenga todas las dependencias
# Debe incluir:
Flask==3.1.2
joblib==1.5.2
pandas==2.3.2
numpy==2.1.3
scikit-learn==1.7.2
gunicorn==21.2.0
```

### ❌ App muy lenta

**Normal en plan gratuito:**
- Primera carga: 30-60 segundos (si estaba dormida)
- Cargas siguientes: 2-3 segundos

---

## 📊 ALTERNATIVAS A RENDER

Si Render no funciona, prueba:

### 2. Railway.app
- Ventaja: Más rápido
- Desventaja: Requiere tarjeta (pero es gratis)
- URL: https://railway.app

### 3. PythonAnywhere
- Ventaja: Especializado en Python
- Desventaja: Más lento, configuración manual
- URL: https://www.pythonanywhere.com

---

## ✅ CHECKLIST ANTES DE DESPLEGAR

Verifica que tengas estos archivos en `simulador_ventas/`:

- [x] `app.py` (modificado para producción)
- [x] `requirements.txt` (solo dependencias necesarias)
- [x] `Procfile` (comando gunicorn)
- [x] `runtime.txt` (versión Python)
- [x] `modelo_ridge.pkl`
- [x] `escalador.pkl`
- [x] `columnas_modelo.pkl`
- [x] `templates/index.html`

---

## 🎓 RECURSOS ADICIONALES

- 📖 Documentación Render: https://render.com/docs
- 💬 Comunidad Render: https://community.render.com
- 🐍 Guía Flask: https://flask.palletsprojects.com

---

## 🆘 ¿NECESITAS AYUDA?

1. Lee los **Logs** en Render (botón "Logs")
2. Revisa que todos los archivos .pkl estén en el repo
3. Verifica que el Procfile esté correcto
4. Prueba localmente primero: `python app.py`

---

## 🎯 RESUMEN EJECUTIVO

| Paso | Acción | Tiempo |
|------|--------|--------|
| 1 | Subir a GitHub | 5 min |
| 2 | Crear cuenta Render | 2 min |
| 3 | Conectar repo | 1 min |
| 4 | Configurar servicio | 2 min |
| 5 | Esperar despliegue | 5-10 min |
| **TOTAL** | **~15 minutos** | ⏱️ |

---

**¡Éxito con tu despliegue! 🚀**

Si sigues esta guía paso a paso, tu app estará en línea en 15 minutos.

**URL final:** `https://tu-app.onrender.com`

**¡Compártela con el mundo! 🌍**

