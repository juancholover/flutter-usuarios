/// Configuración de la aplicación
class AppConfig {
  // 🔧 CONFIGURACIÓN DE API
  // Cambia esta URL según tu plataforma de desarrollo:

  /// Android Emulator
  static const String androidEmulatorUrl = 'http://10.0.2.2:8080';

  /// iOS Simulator
  static const String iosSimulatorUrl = 'http://localhost:8080';

  /// Dispositivo físico (reemplaza con tu IP local)
  /// Encuentra tu IP con: ipconfig (Windows) o ifconfig (Mac/Linux)
  static const String physicalDeviceUrl = 'http://192.168.1.100:8080';

  // ⚙️ SELECCIONA LA URL ACTIVA AQUÍ ⬇️
  static const String backendUrl = androidEmulatorUrl; // Cambia según tu caso

  // 📋 Endpoints
  static const String usuariosEndpoint = '/api/usuarios';

  /// URL completa para usuarios
  static String get usuariosUrl => '$backendUrl$usuariosEndpoint';

  // 🌐 API externa (Posts - JSONPlaceholder)
  static const String postsUrl = 'https://jsonplaceholder.typicode.com/posts';

  // ⏱️ Timeouts
  static const Duration connectionTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);

  // 🎨 Configuración de UI
  static const String appTitle = 'Flutter REST Demo';
  static const bool showDebugBanner = false;
}
