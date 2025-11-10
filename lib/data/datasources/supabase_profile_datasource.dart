import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_profile_model.dart';

/// DataSource para operaciones de perfil con Supabase
class SupabaseProfileDataSource {
  final SupabaseClient client;

  SupabaseProfileDataSource(this.client);

  /// Obtiene el perfil del usuario
  Future<UserProfileModel> getProfile(String userId) async {
    try {
      final response = await client
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();

      return UserProfileModel.fromJson(response);
    } catch (e) {
      throw Exception('Error al obtener el perfil: $e');
    }
  }

  /// Guarda o actualiza el perfil del usuario
  Future<void> saveProfile(UserProfileModel profile) async {
    try {
      await client.from('profiles').upsert(profile.toJson());
    } catch (e) {
      throw Exception('Error al guardar el perfil: $e');
    }
  }

  /// Verifica si el usuario tiene un perfil
  Future<bool> hasProfile(String userId) async {
    try {
      final response = await client
          .from('profiles')
          .select('id')
          .eq('id', userId)
          .maybeSingle();

      return response != null;
    } catch (e) {
      return false;
    }
  }
}
