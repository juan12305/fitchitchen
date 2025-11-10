import 'package:supabase_flutter/supabase_flutter.dart';

/// DataSource para operaciones de autenticación con Supabase
class SupabaseAuthDataSource {
  final SupabaseClient client;

  SupabaseAuthDataSource(this.client);

  /// Inicia sesión con email y contraseña
  Future<String> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Usuario no encontrado');
      }

      return response.user!.id;
    } on AuthException catch (e) {
      // Manejar errores específicos de Supabase Auth
      if (e.statusCode == '400') {
        throw Exception('Credenciales inválidas. Verifica tu email y contraseña.');
      } else if (e.message.contains('Invalid login credentials')) {
        throw Exception('Email o contraseña incorrectos');
      } else if (e.message.contains('Email not confirmed')) {
        throw Exception('Por favor confirma tu email antes de iniciar sesión');
      }
      throw Exception('Error de autenticación: ${e.message}');
    } catch (e) {
      throw Exception('Error al iniciar sesión: $e');
    }
  }

  /// Registra un nuevo usuario
  Future<String> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Error al registrarse');
      }

      return response.user!.id;
    } on AuthException catch (e) {
      if (e.message.contains('User already registered')) {
        throw Exception('Este email ya está registrado');
      }
      throw Exception('Error al registrarse: ${e.message}');
    } catch (e) {
      throw Exception('Error al registrarse: $e');
    }
  }

  /// Cierra la sesión
  Future<void> signOut() async {
    try {
      await client.auth.signOut();
    } catch (e) {
      throw Exception('Error al cerrar sesión: $e');
    }
  }

  /// Obtiene el ID del usuario actual
  Future<String?> getCurrentUserId() async {
    try {
      final user = client.auth.currentUser;
      return user?.id;
    } catch (e) {
      throw Exception('Error al obtener usuario actual: $e');
    }
  }

  /// Verifica si hay un usuario autenticado
  Future<bool> isAuthenticated() async {
    final user = client.auth.currentUser;
    return user != null;
  }
}
