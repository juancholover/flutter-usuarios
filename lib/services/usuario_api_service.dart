import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/usuario.dart';
import '../config/app_config.dart';

class UsuarioApiService {
  // La URL base se configura en lib/config/app_config.dart
  static String get baseUrl => AppConfig.backendUrl;

  /// Obtener todos los usuarios
  Future<List<Usuario>> fetchUsuarios() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/usuarios'));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => Usuario.fromJson(e)).toList();
      }
      throw Exception('Error ${response.statusCode} al obtener usuarios');
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  /// Obtener un usuario por ID
  Future<Usuario?> fetchUsuarioById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/usuarios/$id'));
      if (response.statusCode == 200) {
        return Usuario.fromJson(jsonDecode(response.body));
      }
      if (response.statusCode == 404) {
        return null; // Usuario no encontrado
      }
      throw Exception('Error ${response.statusCode} al obtener usuario');
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  /// Crear un nuevo usuario
  Future<Usuario> createUsuario(Usuario usuario) async {
    try {
      final resp = await http.post(
        Uri.parse('$baseUrl/api/usuarios'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(usuario.toJson()),
      );
      if (resp.statusCode == 200 || resp.statusCode == 201) {
        return Usuario.fromJson(jsonDecode(resp.body));
      }
      throw Exception('Error ${resp.statusCode} al crear usuario');
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  /// Actualizar un usuario existente
  Future<Usuario> updateUsuario(int id, Usuario usuario) async {
    try {
      final resp = await http.put(
        Uri.parse('$baseUrl/api/usuarios/$id'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(usuario.toJson()),
      );
      if (resp.statusCode == 200) {
        return Usuario.fromJson(jsonDecode(resp.body));
      }
      throw Exception('Error ${resp.statusCode} al actualizar usuario');
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  /// Eliminar un usuario
  Future<void> deleteUsuario(int id) async {
    try {
      final resp = await http.delete(Uri.parse('$baseUrl/api/usuarios/$id'));
      if (resp.statusCode != 204 && resp.statusCode != 200) {
        throw Exception('Error ${resp.statusCode} al eliminar usuario');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
