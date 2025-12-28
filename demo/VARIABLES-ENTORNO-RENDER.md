# 🔧 Variables de Entorno para Render

## 📋 Variables OBLIGATORIAS

**Ninguna** - Render proporciona automáticamente `PORT`, que la aplicación ya está configurada para usar.

---

## ⚙️ Variables OPCIONALES (Recomendadas)

Puedes agregar estas variables en la pestaña "Environment" de Render para optimizar la aplicación:

### 1. `JAVA_OPTS` (Recomendado)
**Valor sugerido:**
```
-Xmx512m -Xms256m
```
**Descripción:** Limita el uso de memoria de la JVM. Render tiene límites en el plan gratuito, así que esto ayuda a evitar problemas.

---

### 2. `SPRING_PROFILES_ACTIVE` (Opcional)
**Valor sugerido:**
```
production
```
**Descripción:** Activa el perfil de producción de Spring Boot. Útil si en el futuro creas un `application-production.properties` con configuraciones específicas para producción.

**Nota:** Actualmente no tienes un perfil de producción configurado, así que esto es opcional por ahora.

---

## 📝 Cómo agregar variables en Render

1. Ve a tu servicio en Render
2. Click en la pestaña **"Environment"**
3. En la sección **"Environment Variables"**, click en **"Add Environment Variable"**
4. Agrega las variables una por una:
   - **Key:** `JAVA_OPTS`
   - **Value:** `-Xmx512m -Xms256m`
5. Click en **"Save Changes"**

---

## 🚫 Variables que NO debes agregar

- **`PORT`** - Render lo proporciona automáticamente, NO lo agregues manualmente
- Variables de base de datos - Como usas H2 en memoria, no necesitas configuración de BD (por ahora)

---

## 💡 Ejemplo de configuración mínima recomendada

En la pestaña "Environment Variables" de Render, agrega:

| Key | Value |
|-----|-------|
| `JAVA_OPTS` | `-Xmx512m -Xms256m` |

Eso es todo. Con esto la aplicación debería funcionar correctamente.

---

## 🔄 Si en el futuro cambias a PostgreSQL

Si decides usar PostgreSQL en Render (recomendado para producción), necesitarías agregar:

| Key | Value |
|-----|-------|
| `SPRING_DATASOURCE_URL` | `jdbc:postgresql://[HOST]:[PORT]/[DATABASE]` |
| `SPRING_DATASOURCE_USERNAME` | `[USERNAME]` |
| `SPRING_DATASOURCE_PASSWORD` | `[PASSWORD]` |
| `SPRING_JPA_HIBERNATE_DDL_AUTO` | `update` o `validate` |

Pero por ahora, con H2 en memoria, no necesitas estas variables.

