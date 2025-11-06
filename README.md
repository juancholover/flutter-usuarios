# 📱 Aplicación Flutter - REST API Demo

Aplicación Flutter que demuestra el consumo de APIs REST con dos funcionalidades:

1. **📄 Posts** - Consumo de API pública (JSONPlaceholder)
2. **👥 Usuarios** - CRUD completo con backend Spring Boot

---

## 🚀 Inicio Rápido

### Opción 1: Ejecución Automática (Recomendado)

1. Ejecuta el script de inicio:
   ```
   INICIAR_TODO.bat
   ```
   Esto iniciará automáticamente:
   - Backend Spring Boot (puerto 8080)
   - Aplicación Flutter

2. Crea usuarios de prueba:
   ```
   CREAR_USUARIOS_PRUEBA.bat
   ```

### Opción 2: Ejecución Manual

1. **Inicia el backend:**
   ```bash
   cd c:\Cursos\Aplicacionesmobiles\BDFlutter
   .\mvnw.cmd spring-boot:run
   ```

2. **Inicia Flutter:**
   ```bash
   cd c:\Cursos\Aplicacionesmobiles\app-post-dam
   flutter run
   ```

---

## ⚙️ Configuración Inicial

### 1. Configurar URL del Backend

Edita `lib/config/app_config.dart` y selecciona la URL apropiada:

```dart
// Android Emulator
static const String backendUrl = androidEmulatorUrl; // http://10.0.2.2:8080

// iOS Simulator
static const String backendUrl = iosSimulatorUrl; // http://localhost:8080

// Dispositivo físico (reemplaza con tu IP)
static const String backendUrl = physicalDeviceUrl; // http://192.168.1.XXX:8080
```

### 2. Encontrar tu IP (para dispositivos físicos)

En Windows:
```bash
ipconfig
```
Busca tu dirección IPv4 (ejemplo: 192.168.1.100)

---

## 📂 Estructura del Proyecto

```
lib/
├── config/
│   └── app_config.dart           # ⚙️ Configuración central
├── models/
│   ├── post.dart                 # Modelo Post
│   └── usuario.dart              # Modelo Usuario
├── services/
│   ├── api_service.dart          # Servicio Posts
│   └── usuario_api_service.dart  # Servicio Usuarios
├── pages/
│   ├── home_page.dart            # Lista de Posts
│   ├── post_detail_page.dart     # Detalle de Post
│   ├── usuarios_page.dart        # Lista de Usuarios
│   ├── usuario_detail_page.dart  # Detalle de Usuario
│   └── usuario_form_page.dart    # Crear/Editar Usuario
└── main.dart                     # App principal con navegación
```

---

## 🎯 Funcionalidades

### Gestión de Usuarios (CRUD Completo)

✅ **Listar usuarios** - Ver todos con pull-to-refresh
✅ **Ver detalle** - Información completa de cada usuario  
✅ **Crear usuario** - Formulario con validaciones
✅ **Editar usuario** - Actualización de datos
✅ **Eliminar usuario** - Con confirmación

### Validaciones Implementadas

- **Nombre**: Obligatorio, mínimo 3 caracteres
- **Email**: Obligatorio, formato válido (usuario@dominio.com)
- **Edad**: Opcional, rango 0-150 años

---

## 🔧 URLs y Endpoints

### Backend Spring Boot
- **Base**: http://localhost:8080
- **H2 Console**: http://localhost:8080/h2-console

### Endpoints Usuarios
| Método | Endpoint | Descripción |
|--------|----------|-------------|
| GET | `/api/usuarios` | Listar todos |
| GET | `/api/usuarios/{id}` | Obtener por ID |
| POST | `/api/usuarios` | Crear nuevo |
| PUT | `/api/usuarios/{id}` | Actualizar |
| DELETE | `/api/usuarios/{id}` | Eliminar |

---

## 🧪 Pruebas Rápidas

### Crear usuario con curl

```bash
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Test User\",\"email\":\"test@example.com\",\"edad\":25}"
```

### Listar todos los usuarios

```bash
curl http://localhost:8080/api/usuarios
```

### O usa el script:
```bash
CREAR_USUARIOS_PRUEBA.bat
```

---

## 📖 Documentación Detallada

- **[INSTRUCCIONES_USUARIOS.md](INSTRUCCIONES_USUARIOS.md)** - Guía completa de uso
- **Backend**: Ver `c:\Cursos\Aplicacionesmobiles\BDFlutter\README.md`

---

## ⚠️ Solución de Problemas

### Error: "Error de conexión"

1. Verifica que el backend esté corriendo:
   ```bash
   curl http://localhost:8080/api/usuarios
   ```

2. Revisa la configuración en `lib/config/app_config.dart`

3. Para Android Emulator, usa: `http://10.0.2.2:8080`

### La lista está vacía

La base de datos H2 es en memoria y se reinicia al parar el servidor.

**Solución**: Ejecuta `CREAR_USUARIOS_PRUEBA.bat`

### Puerto 8080 ocupado

Cambia el puerto en `application.properties` del backend:
```properties
server.port=8081
```

Y actualiza `app_config.dart` en Flutter.

---

## 🎨 Características de UI

- ✅ Material Design 3
- ✅ Navegación con Navigation Bar
- ✅ Avatares con iniciales
- ✅ Validación de formularios
- ✅ Loading indicators
- ✅ Pull-to-refresh
- ✅ SnackBars para feedback
- ✅ Confirmaciones para acciones destructivas

---

## 📦 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.0              # Cliente HTTP
  cupertino_icons: ^1.0.8   # Iconos iOS
```

---

## 🚀 Comandos Útiles

```bash
# Ver dispositivos conectados
flutter devices

# Ejecutar en dispositivo específico
flutter run -d <device-id>

# Hot reload (en app corriendo)
r

# Hot restart (en app corriendo)
R

# Limpiar build
flutter clean

# Obtener dependencias
flutter pub get
```

---

## 📝 Notas Importantes

1. **Base de datos temporal**: H2 se reinicia al parar el backend
2. **CORS**: Ya habilitado en el backend
3. **IDs**: Autogenerados por el backend
4. **Validaciones**: En frontend y backend

---

## 🎓 Aprendizaje Implementado

- ✅ Consumo de APIs REST (GET, POST, PUT, DELETE)
- ✅ Manejo de estados con StatefulWidget
- ✅ Formularios con validación
- ✅ Navegación entre pantallas
- ✅ FutureBuilder para datos asíncronos
- ✅ Pull-to-refresh
- ✅ Manejo de errores
- ✅ JSON serialization/deserialization
- ✅ Material Design 3
- ✅ Configuración centralizada

---

## 📞 Recursos

- **Backend**: Spring Boot + H2
- **Frontend**: Flutter + Material 3
- **HTTP Client**: package:http
- **API Pública**: JSONPlaceholder

---

**¡Listo para usar!** 🎉

Para más detalles, consulta [INSTRUCCIONES_USUARIOS.md](INSTRUCCIONES_USUARIOS.md)

