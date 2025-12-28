# ============================================
# Stage 1: Build - Compilar la aplicación
# ============================================
FROM maven:3.9-eclipse-temurin-21 AS build

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos de configuración de Maven
COPY pom.xml .
COPY mvnw .
COPY .mvn .mvn

# Descargar dependencias (caché de capas)
RUN mvn dependency:go-offline -B

# Copiar código fuente
COPY src ./src

# Compilar la aplicación (crear JAR)
RUN mvn clean package -DskipTests

# ============================================
# Stage 2: Runtime - Imagen final ligera
# ============================================
FROM eclipse-temurin:21-jre-alpine

# Instalar curl para health checks (opcional pero útil)
RUN apk add --no-cache curl

# Crear usuario no-root para seguridad
RUN addgroup -S spring && adduser -S spring -G spring
USER spring:spring

# Establecer directorio de trabajo
WORKDIR /app

# Copiar el JAR compilado desde la etapa de build
COPY --from=build /app/target/*.jar app.jar

# Exponer puerto (Render puede asignar uno dinámico)
EXPOSE 8080

# Variables de entorno por defecto
ENV JAVA_OPTS="-Xmx512m -Xms256m"

# Health check (verifica que el servidor responda)
# Nota: Si agregas Spring Boot Actuator, puedes cambiar a /actuator/health
# Usa el puerto por defecto 8080 para el health check interno
HEALTHCHECK --interval=30s --timeout=3s --start-period=40s --retries=3 \
  CMD curl -f http://localhost:8080/api/categorias || exit 1

# Comando para ejecutar la aplicación
# Render proporciona la variable PORT, la usamos si está disponible
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -Dserver.port=${PORT:-8080} -jar app.jar"]

