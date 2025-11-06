@echo off
echo ========================================
echo  INICIANDO BACKEND Y FLUTTER
echo ========================================
echo.

echo [1/2] Iniciando backend Spring Boot...
echo.
start "Backend Spring Boot" cmd /k "cd c:\Cursos\Aplicacionesmobiles\BDFlutter && .\mvnw.cmd spring-boot:run"

echo Esperando 10 segundos para que el backend inicie...
timeout /t 10 /nobreak >nul

echo.
echo [2/2] Iniciando aplicacion Flutter...
echo.
start "Flutter App" cmd /k "cd c:\Cursos\Aplicacionesmobiles\app-post-dam && flutter run"

echo.
echo ========================================
echo  TODO INICIADO
echo ========================================
echo.
echo Backend: http://localhost:8080
echo H2 Console: http://localhost:8080/h2-console
echo.
echo Presiona cualquier tecla para cerrar esta ventana...
pause >nul
