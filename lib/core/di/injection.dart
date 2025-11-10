import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/datasources/gemini_datasource.dart';
import '../../data/datasources/supabase_auth_datasource.dart';
import '../../data/datasources/supabase_profile_datasource.dart';
import '../../data/datasources/supabase_recipe_datasource.dart';
import '../../data/datasources/hive_recipe_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../data/repositories/recipe_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../../domain/usecases/generate_recipes.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/get_recipes.dart';
import '../../domain/usecases/save_profile.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_out.dart';
import '../../domain/usecases/sign_up.dart';
import '../../domain/usecases/toggle_favorite.dart';
import '../../domain/usecases/get_favorite_recipes.dart';

final getIt = GetIt.instance;

/// Inicializa todas las dependencias
Future<void> initDependencies() async {
  // Cargar variables de entorno
  await dotenv.load();

  // Cargar prompts
  final promptsJson = await rootBundle.loadString(
    'assets/prompts/prompts.json',
  );
  final prompts = json.decode(promptsJson) as Map<String, dynamic>;

  // Inicializar Hive (sin adapters, usando Maps)
  await Hive.initFlutter();

  // Inicializar Supabase
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  final supabaseClient = Supabase.instance.client;

  // Inicializar Gemini
  final geminiModel = GenerativeModel(
    model: 'gemini-2.0-flash-lite',
    apiKey: dotenv.env['GEMINI_API_KEY']!,
  );

  // Data Sources - Local
  final hiveDataSource = HiveRecipeDataSource();
  await hiveDataSource.init();
  getIt.registerLazySingleton(() => hiveDataSource);

  // Data Sources - Remote
  getIt.registerLazySingleton(() => SupabaseAuthDataSource(supabaseClient));

  getIt.registerLazySingleton(() => SupabaseProfileDataSource(supabaseClient));

  getIt.registerLazySingleton(() => SupabaseRecipeDataSource(supabaseClient));

  getIt.registerLazySingleton(
    () => GeminiDataSource(
      model: geminiModel,
      systemPrompt: prompts['system'] as String,
      recipeTemplate: prompts['recipe_generation']['template'] as String,
    ),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<RecipeRepository>(
    () => RecipeRepositoryImpl(getIt(), getIt(), getIt()),
  );

  // Use Cases
  getIt.registerLazySingleton(() => SignIn(getIt()));
  getIt.registerLazySingleton(() => SignUp(getIt()));
  getIt.registerLazySingleton(() => SignOut(getIt()));
  getIt.registerLazySingleton(() => GetCurrentUser(getIt()));
  getIt.registerLazySingleton(() => GetProfile(getIt()));
  getIt.registerLazySingleton(() => SaveProfile(getIt()));
  getIt.registerLazySingleton(() => GenerateRecipes(getIt()));
  getIt.registerLazySingleton(() => GetRecipes(getIt()));
  getIt.registerLazySingleton(() => ToggleFavorite(getIt()));
  getIt.registerLazySingleton(() => GetFavoriteRecipes(getIt()));
}
