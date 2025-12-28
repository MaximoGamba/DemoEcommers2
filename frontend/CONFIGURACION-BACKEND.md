# 🔧 Configuración de URL del Backend

## ✅ Cambios Realizados

Se actualizó `src/services/apiClient.js` para usar variables de entorno, permitiendo cambiar fácilmente entre desarrollo y producción.

## 📝 Configuración para Desarrollo Local

1. Crea un archivo `.env.local` en la carpeta `frontend/` con este contenido:

```env
VITE_API_URL=http://localhost:8080/api
```

2. Reinicia el servidor de desarrollo si está corriendo:
   ```bash
   npm run dev
   ```

## 🚀 Configuración para Producción

Para desplegar el frontend en producción (Vercel, Netlify, etc.), crea un archivo `.env.production` o configura la variable de entorno en tu plataforma:

### Opción 1: Archivo `.env.production`
Crea un archivo `.env.production` en la carpeta `frontend/`:

```env
VITE_API_URL=https://demoecommers2.onrender.com/api
```

### Opción 2: Variable de Entorno en Plataforma de Hosting

Si despliegas en **Vercel**, **Netlify**, o similar, agrega esta variable de entorno en la configuración del proyecto:

- **Key:** `VITE_API_URL`
- **Value:** `https://demoecommers2.onrender.com/api`

## 🔍 Verificación

Después de configurar, verifica que la aplicación esté usando la URL correcta:

1. Abre la consola del navegador (F12)
2. Ve a la pestaña "Network"
3. Haz una petición (ej: cargar productos)
4. Verifica que la URL del backend sea la correcta según tu entorno

## 📌 Notas Importantes

- Las variables de entorno en Vite deben comenzar con `VITE_` para ser expuestas al cliente
- El archivo `.env.local` no se debe subir a git (ya está en .gitignore)
- El archivo `.env.production` sí se puede subir a git si quieres
- Si no se define la variable, usará `http://localhost:8080/api` por defecto

