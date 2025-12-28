# 🐳 Docker Setup para Render

Este proyecto está configurado para desplegarse en Render usando Docker.

## 📋 Archivos Creados

- **`Dockerfile`**: Imagen Docker multi-stage optimizada para Spring Boot
- **`.dockerignore`**: Excluye archivos innecesarios del build
- **`render.yaml`**: Configuración opcional para Render (blueprint)

## 🚀 Despliegue en Render

### Opción 1: Usando Dockerfile (Recomendado)

1. **Sube tu código a GitHub/GitLab/Bitbucket**
2. **En Render:**
   - Ve a tu dashboard
   - Click en "New" → "Web Service"
   - Conecta tu repositorio
   - Render detectará automáticamente el `Dockerfile`
   - Configura:
     - **Name**: `techstore-backend` (o el que prefieras)
     - **Environment**: `Docker`
     - **Dockerfile Path**: `demo/Dockerfile` (si tu repo tiene la carpeta demo)
     - **Docker Context**: `demo` (o `.` si el Dockerfile está en la raíz)
   - Click en "Create Web Service"

### Opción 2: Usando render.yaml (Blueprint)

1. Si prefieres usar el blueprint:
   - Render detectará automáticamente el `render.yaml`
   - Sigue las instrucciones en Render para importar el blueprint

## ⚙️ Variables de Entorno

Render automáticamente proporciona:
- **`PORT`**: Puerto dinámico asignado por Render (la app lo usa automáticamente)

Opcionales que puedes configurar:
- **`JAVA_OPTS`**: Opciones de JVM (ej: `-Xmx512m -Xms256m`)
- **`SPRING_PROFILES_ACTIVE`**: Perfil de Spring (ej: `production`)

## 🔧 Construcción Local (Opcional)

Para probar la imagen Docker localmente:

```bash
# Construir la imagen
cd demo
docker build -t techstore-backend .

# Ejecutar el contenedor
docker run -p 8080:8080 techstore-backend

# O con variable PORT personalizada
docker run -p 3000:3000 -e PORT=3000 techstore-backend
```

## 📝 Notas Importantes

1. **Base de Datos H2**: Actualmente usa H2 en memoria. Los datos se perderán al reiniciar.
   - Para producción, considera usar PostgreSQL (Render ofrece bases de datos PostgreSQL)

2. **Puerto Dinámico**: La aplicación está configurada para usar la variable `PORT` que Render proporciona automáticamente.

3. **Health Checks**: El Dockerfile incluye un health check básico. Si agregas Spring Boot Actuator, puedes mejorar esto.

4. **Logs**: Los logs de la aplicación estarán disponibles en el dashboard de Render.

## 🐛 Troubleshooting

- **Error de puerto**: Asegúrate de que `application.properties` use `${PORT:8080}`
- **Build falla**: Verifica que Maven pueda descargar todas las dependencias
- **App no inicia**: Revisa los logs en Render para ver errores específicos

## 🔄 Actualizar la Aplicación

Render detecta automáticamente cambios en tu repositorio y puede auto-desplegar si lo configuraste. O puedes hacerlo manualmente desde el dashboard.

