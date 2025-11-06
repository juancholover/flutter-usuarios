# 📱 Aplicación Flutter - Gestión de Usuarios y Posts

Esta aplicación Flutter ahora incluye **dos funcionalidades**:

1. **Posts** - Consumo de API pública (JSONPlaceholder)
2. **Usuarios** - Integración completa con tu backend Spring Boot

---

## 🚀 Configuración Rápida

### 1. Verificar que el backend esté corriendo

**Inicia el servidor Spring Boot:**
```bash
cd c:\Cursos\Aplicacionesmobiles\BDFlutter
.\mvnw.cmd spring-boot:run
```

El servidor debe estar corriendo en: **http://localhost:8080**

### 2. Configurar la URL del backend en Flutter

Edita el archivo `lib/services/usuario_api_service.dart` y ajusta la `baseUrl` según tu plataforma:

```dart
// Android Emulator
static const baseUrl = 'http://10.0.2.2:8080';

// iOS Simulator
static const baseUrl = 'http://localhost:8080';

// Dispositivo físico (encuentra tu IP con ipconfig)
static const baseUrl = 'http://192.168.1.XXX:8080';
```

### 3. Ejecutar la aplicación Flutter

```bash
cd c:\Cursos\Aplicacionesmobiles\app-post-dam
flutter run
```

---

## 📂 Estructura de Archivos Nuevos

```
lib/
├── models/
│   ├── post.dart              # Modelo existente
│   └── usuario.dart           # ✨ NUEVO - Modelo Usuario
├── services/
│   ├── api_service.dart       # Servicio existente (Posts)
│   └── usuario_api_service.dart   # ✨ NUEVO - Servicio Usuarios
└── pages/
    ├── home_page.dart         # Lista de Posts
    ├── post_detail_page.dart  # Detalle de Post
    ├── usuarios_page.dart     # ✨ NUEVO - Lista de Usuarios
    ├── usuario_detail_page.dart   # ✨ NUEVO - Detalle de Usuario
    └── usuario_form_page.dart # ✨ NUEVO - Crear/Editar Usuario
```

---

## 🎯 Funcionalidades Implementadas

### Gestión de Usuarios (CRUD Completo)

✅ **Listar todos los usuarios**
- Ver lista completa con nombre, email y edad
- Pull-to-refresh para recargar datos
- Búsqueda rápida por inicial del nombre

✅ **Ver detalle de usuario**
- Tap en cualquier usuario para ver sus detalles completos
- Diseño de tarjeta con avatar e información organizada

✅ **Crear nuevo usuario**
- Botón flotante (+) para agregar usuarios
- Validación de campos (nombre, email, edad)
- Email con validación de formato

✅ **Editar usuario**
- Menú contextual en cada usuario (⋮)
- Formulario pre-rellenado con datos actuales
- Actualización en tiempo real

✅ **Eliminar usuario**
- Confirmación antes de eliminar
- Feedback visual con SnackBar

---

## 🔧 Cómo Usar la App

### Navegación Principal

La aplicación tiene **2 pestañas** en la barra inferior:

1. **Posts** 📄 - API pública JSONPlaceholder (funcionalidad existente)
2. **Usuarios** 👥 - Tu backend Spring Boot (nueva funcionalidad)

### Gestión de Usuarios

#### 1️⃣ Ver lista de usuarios
- Abre la pestaña "Usuarios"
- Verás la lista de todos los usuarios registrados
- Desliza hacia abajo para refrescar (pull-to-refresh)

#### 2️⃣ Crear un nuevo usuario
- Presiona el botón **+** (flotante, esquina inferior derecha)
- Completa el formulario:
  - **Nombre**: obligatorio, mínimo 3 caracteres
  - **Email**: obligatorio, formato válido
  - **Edad**: opcional, debe ser un número entre 0-150
- Presiona "Crear Usuario"

#### 3️⃣ Ver detalles de un usuario
- Tap en cualquier usuario de la lista
- Verás una pantalla con todos sus detalles

#### 4️⃣ Editar un usuario
- En la lista, presiona el menú **⋮** del usuario
- Selecciona "Editar"
- Modifica los campos necesarios
- Presiona "Guardar Cambios"

#### 5️⃣ Eliminar un usuario
- En la lista, presiona el menú **⋮** del usuario
- Selecciona "Eliminar"
- Confirma la acción

---

## 🧪 Pruebas Rápidas

### Crear usuarios de prueba desde el backend

```bash
# Usuario 1
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Ana García\",\"email\":\"ana@test.com\",\"edad\":25}"

# Usuario 2
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Luis Martínez\",\"email\":\"luis@test.com\",\"edad\":32}"

# Usuario 3
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"María López\",\"email\":\"maria@test.com\",\"edad\":28}"
```

Luego recarga la lista en la app (pull-to-refresh o botón recargar).

---

## ⚠️ Solución de Problemas

### Error: "Error de conexión"

**Problema**: La app no puede conectarse al backend.

**Soluciones**:
1. Verifica que el backend esté corriendo: `http://localhost:8080`
2. Revisa la `baseUrl` en `usuario_api_service.dart`:
   - Android Emulator: `http://10.0.2.2:8080`
   - iOS Simulator: `http://localhost:8080`
   - Dispositivo físico: `http://<TU_IP>:8080`
3. Verifica que no haya firewall bloqueando el puerto 8080

### La lista está vacía

**Normal**: La base de datos H2 es en memoria y se reinicia con el servidor.

**Solución**: Crea usuarios de prueba con los comandos curl de arriba.

### Error 404 al obtener usuario

**Problema**: El usuario fue eliminado o no existe.

**Solución**: Vuelve a crear el usuario o verifica el ID.

### Cambios no se ven inmediatamente

**Solución**: Usa el botón de refrescar (🔄) o pull-to-refresh (desliza hacia abajo).

---

## 🎨 Características de UI/UX

- ✅ Material Design 3
- ✅ Avatar con inicial del nombre
- ✅ Validación de formularios en tiempo real
- ✅ Mensajes de error/éxito con SnackBar
- ✅ Loading indicators durante peticiones
- ✅ Confirmaciones para acciones destructivas
- ✅ Navegación intuitiva con Navigation Bar
- ✅ Pull-to-refresh en listas
- ✅ Iconos descriptivos

---

## 📊 Endpoints del Backend Utilizados

| Método | Endpoint | Uso en la App |
|--------|----------|---------------|
| GET | `/api/usuarios` | Listar usuarios (usuarios_page.dart) |
| GET | `/api/usuarios/{id}` | Ver detalle (usuario_detail_page.dart) |
| POST | `/api/usuarios` | Crear usuario (usuario_form_page.dart) |
| PUT | `/api/usuarios/{id}` | Editar usuario (usuario_form_page.dart) |
| DELETE | `/api/usuarios/{id}` | Eliminar usuario (usuarios_page.dart) |

---

## 🔐 Datos de Ejemplo para Pruebas

```json
{
  "nombre": "Carlos Rodríguez",
  "email": "carlos@example.com",
  "edad": 30
}
```

```json
{
  "nombre": "Sofía Hernández",
  "email": "sofia@example.com",
  "edad": 22
}
```

```json
{
  "nombre": "Pedro Sánchez",
  "email": "pedro@example.com",
  "edad": 45
}
```

---

## 📝 Notas Importantes

1. **Base de datos temporal**: H2 in-memory se reinicia al parar el backend
2. **CORS habilitado**: El backend acepta peticiones desde cualquier origen
3. **Validaciones**: Email y edad son validados en el frontend
4. **IDs autogenerados**: El backend asigna IDs automáticamente

---

## 🚀 Próximos Pasos (Mejoras Opcionales)

- [ ] Paginación en lista de usuarios
- [ ] Búsqueda/filtrado de usuarios
- [ ] Ordenamiento (por nombre, edad, etc.)
- [ ] Persistencia con SQLite local
- [ ] Sincronización offline
- [ ] Validación de email único en el backend
- [ ] Autenticación de usuarios
- [ ] Foto de perfil para usuarios

---

## 🤝 Soporte

Si tienes problemas:
1. Revisa la consola de Flutter para errores
2. Verifica los logs del backend Spring Boot
3. Comprueba la consola H2: http://localhost:8080/h2-console

---

**¡Listo!** 🎉 Ya tienes una aplicación Flutter completa con integración a tu backend Spring Boot.
