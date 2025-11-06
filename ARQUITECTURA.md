# 🏗️ Arquitectura de la Aplicación

```
┌─────────────────────────────────────────────────────────────────┐
│                     APLICACIÓN FLUTTER                          │
│                    (app-post-dam)                               │
└─────────────────────────────────────────────────────────────────┘
                              │
                              │ Navigation Bar
                              ▼
                    ┌─────────┴─────────┐
                    │                   │
            ┌───────▼──────┐    ┌──────▼──────────┐
            │   Posts      │    │   Usuarios      │
            │   (Pestaña)  │    │   (Pestaña)     │
            └───────┬──────┘    └──────┬──────────┘
                    │                  │
                    │                  │
         ┌──────────▼──────────┐      │
         │                     │      │
    ┌────▼─────┐         ┌────▼──────▼────────┐
    │ HomePage │         │   UsuariosPage     │
    │          │         │                    │
    │ - Lista  │         │ - Lista usuarios   │
    │ - Crear  │         │ - Crear            │
    └────┬─────┘         │ - Editar           │
         │               │ - Eliminar         │
         │               └────┬────────┬──────┘
         │                    │        │
    ┌────▼──────────┐   ┌─────▼────┐  │
    │PostDetailPage │   │Usuario   │  │
    │               │   │DetailPage│  │
    └───────────────┘   └──────────┘  │
                                      │
                                ┌─────▼────────┐
                                │Usuario       │
                                │FormPage      │
                                └──────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                        CAPA DE SERVICIOS                        │
└─────────────────────────────────────────────────────────────────┘

    ┌──────────────────┐           ┌─────────────────────┐
    │  ApiService      │           │ UsuarioApiService   │
    │  (Posts)         │           │ (Usuarios)          │
    │                  │           │                     │
    │ - fetchPosts()   │           │ - fetchUsuarios()   │
    │ - createPost()   │           │ - fetchUsuarioById()│
    │ - deletePost()   │           │ - createUsuario()   │
    └────────┬─────────┘           │ - updateUsuario()   │
             │                     │ - deleteUsuario()   │
             │                     └──────────┬──────────┘
             │                                │
             │                                │
┌────────────▼──────────┐      ┌──────────────▼─────────────┐
│ JSONPlaceholder API   │      │   AppConfig                │
│ (API Pública)         │      │   - backendUrl             │
│                       │      │   - androidEmulatorUrl     │
│ https://json...       │      │   - iosSimulatorUrl        │
└───────────────────────┘      │   - physicalDeviceUrl      │
                               └────────────┬───────────────┘
                                            │
                                            │ HTTP Client
                                            │
┌───────────────────────────────────────────▼───────────────────┐
│                    BACKEND SPRING BOOT                        │
│                      (BDFlutter)                              │
│                                                               │
│  ┌────────────────────────────────────────────────────────┐  │
│  │            UsuarioController                           │  │
│  │  (REST API Endpoints)                                  │  │
│  │                                                         │  │
│  │  GET    /api/usuarios       → Listar todos            │  │
│  │  GET    /api/usuarios/{id}  → Obtener por ID          │  │
│  │  POST   /api/usuarios       → Crear nuevo             │  │
│  │  PUT    /api/usuarios/{id}  → Actualizar              │  │
│  │  DELETE /api/usuarios/{id}  → Eliminar                │  │
│  └─────────────────┬──────────────────────────────────────┘  │
│                    │                                          │
│  ┌─────────────────▼──────────────────────────────────────┐  │
│  │            UsuarioRepository                           │  │
│  │  (JPA Repository)                                      │  │
│  └─────────────────┬──────────────────────────────────────┘  │
│                    │                                          │
│  ┌─────────────────▼──────────────────────────────────────┐  │
│  │            Usuario (Entity)                            │  │
│  │  - id: Long                                            │  │
│  │  - nombre: String                                      │  │
│  │  - email: String                                       │  │
│  │  - edad: Integer                                       │  │
│  └─────────────────┬──────────────────────────────────────┘  │
│                    │                                          │
│  ┌─────────────────▼──────────────────────────────────────┐  │
│  │       Base de Datos H2 (en memoria)                    │  │
│  │       jdbc:h2:mem:bdflutterdb                          │  │
│  └────────────────────────────────────────────────────────┘  │
└───────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                       FLUJO DE DATOS                            │
└─────────────────────────────────────────────────────────────────┘

EJEMPLO: Crear Usuario

1. Usuario presiona botón "+" en UsuariosPage
2. Se abre UsuarioFormPage con formulario
3. Usuario completa: nombre, email, edad
4. Presiona "Crear Usuario"
5. UsuarioFormPage → UsuarioApiService.createUsuario()
6. UsuarioApiService → POST http://10.0.2.2:8080/api/usuarios
7. UsuarioController recibe petición
8. Valida y crea Usuario en base de datos
9. Retorna Usuario con ID generado
10. UsuarioApiService deserializa JSON → Usuario
11. UsuarioFormPage muestra SnackBar de éxito
12. Cierra formulario y vuelve a UsuariosPage
13. UsuariosPage recarga lista automáticamente

┌─────────────────────────────────────────────────────────────────┐
│                     MODELOS DE DATOS                            │
└─────────────────────────────────────────────────────────────────┘

FLUTTER (Dart):                BACKEND (Java):

┌──────────────────┐          ┌──────────────────┐
│ Usuario          │          │ Usuario          │
│                  │   ←→     │ (@Entity)        │
│ - id: int?       │  JSON    │                  │
│ - nombre: String │          │ - id: Long       │
│ - email: String  │          │ - nombre: String │
│ - edad: int?     │          │ - email: String  │
│                  │          │ - edad: Integer  │
│ fromJson()       │          │                  │
│ toJson()         │          │ getters/setters  │
└──────────────────┘          └──────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                  CONFIGURACIÓN DE URLS                          │
└─────────────────────────────────────────────────────────────────┘

Plataforma          │ URL                      │ Configurado en
────────────────────┼──────────────────────────┼───────────────────
Android Emulator    │ http://10.0.2.2:8080     │ app_config.dart
iOS Simulator       │ http://localhost:8080    │ app_config.dart
Dispositivo físico  │ http://192.168.1.X:8080  │ app_config.dart
Servidor local      │ http://localhost:8080    │ application.properties

┌─────────────────────────────────────────────────────────────────┐
│                      TECNOLOGÍAS                                │
└─────────────────────────────────────────────────────────────────┘

FRONTEND:
  - Flutter SDK 3.9.2+
  - Dart
  - Material Design 3
  - HTTP package (^1.2.0)

BACKEND:
  - Java 17+
  - Spring Boot 3.5.7
  - Spring Data JPA
  - H2 Database (in-memory)
  - Maven

COMUNICACIÓN:
  - REST API
  - JSON
  - HTTP/HTTPS
  - CORS habilitado
```
