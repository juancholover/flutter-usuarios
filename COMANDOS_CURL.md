# 🧪 Comandos de Prueba - API Usuarios

Este archivo contiene comandos `curl` para probar todos los endpoints del backend.

---

## 📋 Listar todos los usuarios

```bash
curl http://localhost:8080/api/usuarios
```

### Respuesta esperada:
```json
[
  {
    "id": 1,
    "nombre": "Ana García",
    "email": "ana@test.com",
    "edad": 25
  }
]
```

---

## 🔍 Obtener usuario por ID

```bash
curl http://localhost:8080/api/usuarios/1
```

### Respuesta esperada:
```json
{
  "id": 1,
  "nombre": "Ana García",
  "email": "ana@test.com",
  "edad": 25
}
```

---

## ➕ Crear nuevo usuario

### Con edad:
```bash
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Pedro Sánchez\",\"email\":\"pedro@test.com\",\"edad\":35}"
```

### Sin edad (opcional):
```bash
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Laura Gómez\",\"email\":\"laura@test.com\"}"
```

### Respuesta esperada:
```json
{
  "id": 6,
  "nombre": "Pedro Sánchez",
  "email": "pedro@test.com",
  "edad": 35
}
```

---

## ✏️ Actualizar usuario existente

Actualiza el usuario con ID=1:

```bash
curl -X PUT http://localhost:8080/api/usuarios/1 ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Ana García Actualizada\",\"email\":\"ana.nueva@test.com\",\"edad\":26}"
```

### Respuesta esperada:
```json
{
  "id": 1,
  "nombre": "Ana García Actualizada",
  "email": "ana.nueva@test.com",
  "edad": 26
}
```

---

## 🗑️ Eliminar usuario

Elimina el usuario con ID=1:

```bash
curl -X DELETE http://localhost:8080/api/usuarios/1
```

### Respuesta esperada:
```
204 No Content
```

---

## 🧪 Casos de Prueba Completos

### 1. Crear 5 usuarios de prueba:

```bash
curl -X POST http://localhost:8080/api/usuarios -H "Content-Type: application/json" -d "{\"nombre\":\"Ana García\",\"email\":\"ana@test.com\",\"edad\":25}"

curl -X POST http://localhost:8080/api/usuarios -H "Content-Type: application/json" -d "{\"nombre\":\"Luis Martínez\",\"email\":\"luis@test.com\",\"edad\":32}"

curl -X POST http://localhost:8080/api/usuarios -H "Content-Type: application/json" -d "{\"nombre\":\"María López\",\"email\":\"maria@test.com\",\"edad\":28}"

curl -X POST http://localhost:8080/api/usuarios -H "Content-Type: application/json" -d "{\"nombre\":\"Carlos Rodríguez\",\"email\":\"carlos@test.com\",\"edad\":30}"

curl -X POST http://localhost:8080/api/usuarios -H "Content-Type: application/json" -d "{\"nombre\":\"Sofía Hernández\",\"email\":\"sofia@test.com\",\"edad\":22}"
```

### 2. Listar todos:

```bash
curl http://localhost:8080/api/usuarios
```

### 3. Obtener el tercero:

```bash
curl http://localhost:8080/api/usuarios/3
```

### 4. Actualizar el segundo:

```bash
curl -X PUT http://localhost:8080/api/usuarios/2 ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Luis Martínez Actualizado\",\"email\":\"luis.nuevo@test.com\",\"edad\":33}"
```

### 5. Eliminar el cuarto:

```bash
curl -X DELETE http://localhost:8080/api/usuarios/4
```

### 6. Verificar que se eliminó:

```bash
curl http://localhost:8080/api/usuarios
```

---

## ⚙️ Opciones útiles de curl

### Ver headers de respuesta:
```bash
curl -i http://localhost:8080/api/usuarios
```

### Ver solo el código de respuesta:
```bash
curl -o /dev/null -s -w "%{http_code}\n" http://localhost:8080/api/usuarios
```

### Ver detalles de la petición:
```bash
curl -v http://localhost:8080/api/usuarios
```

### Formatear JSON en la respuesta (con jq instalado):
```bash
curl http://localhost:8080/api/usuarios | jq
```

---

## 🔴 Casos de Error

### Obtener usuario inexistente (404):
```bash
curl http://localhost:8080/api/usuarios/999
```

### Crear usuario sin nombre (error de validación):
```bash
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"email\":\"sin.nombre@test.com\",\"edad\":25}"
```

### Email inválido:
```bash
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Test\",\"email\":\"email-invalido\",\"edad\":25}"
```

---

## 🌐 H2 Console

Para ver la base de datos directamente:

1. Abre: http://localhost:8080/h2-console
2. Usa estas credenciales:
   - **JDBC URL**: `jdbc:h2:mem:bdflutterdb`
   - **User Name**: `sa`
   - **Password**: _(dejar vacío)_

### Consultas SQL útiles:

```sql
-- Ver todos los usuarios
SELECT * FROM usuarios;

-- Contar usuarios
SELECT COUNT(*) FROM usuarios;

-- Buscar por email
SELECT * FROM usuarios WHERE email LIKE '%test.com';

-- Ordenar por edad
SELECT * FROM usuarios ORDER BY edad DESC;

-- Usuarios mayores de 25 años
SELECT * FROM usuarios WHERE edad > 25;
```

---

## 📝 Notas

- **Base de datos en memoria**: Los datos se pierden al reiniciar el servidor
- **Puerto predeterminado**: 8080
- **CORS**: Habilitado para todos los orígenes
- **Formato**: Todos los requests/responses usan JSON

---

**Tip**: Usa el script `CREAR_USUARIOS_PRUEBA.bat` para crear usuarios de prueba automáticamente.
