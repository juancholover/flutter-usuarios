@echo off
echo ========================================
echo  CREANDO USUARIOS DE PRUEBA
echo ========================================
echo.

echo Creando Usuario 1: Ana Garcia...
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Ana Garcia\",\"email\":\"ana@test.com\",\"edad\":25}"
echo.
echo.

echo Creando Usuario 2: Luis Martinez...
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Luis Martinez\",\"email\":\"luis@test.com\",\"edad\":32}"
echo.
echo.

echo Creando Usuario 3: Maria Lopez...
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Maria Lopez\",\"email\":\"maria@test.com\",\"edad\":28}"
echo.
echo.

echo Creando Usuario 4: Carlos Rodriguez...
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Carlos Rodriguez\",\"email\":\"carlos@test.com\",\"edad\":30}"
echo.
echo.

echo Creando Usuario 5: Sofia Hernandez...
curl -X POST http://localhost:8080/api/usuarios ^
  -H "Content-Type: application/json" ^
  -d "{\"nombre\":\"Sofia Hernandez\",\"email\":\"sofia@test.com\",\"edad\":22}"
echo.
echo.

echo ========================================
echo  USUARIOS CREADOS
echo ========================================
echo.
echo Ahora puedes ver los usuarios en la app Flutter
echo o listarlos con: curl http://localhost:8080/api/usuarios
echo.
pause
