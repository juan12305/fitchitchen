import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/recipe_generation_options.dart';

/// DataSource para generar recetas con Gemini AI
class GeminiDataSource {
  final GenerativeModel model;
  final String systemPrompt;
  final String recipeTemplate;

  GeminiDataSource({
    required this.model,
    required this.systemPrompt,
    required this.recipeTemplate,
  });

  /// Genera recetas personalizadas usando Gemini
  Future<List<Map<String, dynamic>>> generateRecipes(
    UserProfile profile, {
    RecipeGenerationOptions? options,
  }) async {
    try {
      // Usar opciones por defecto si no se proporcionan
      final opts = options ?? const RecipeGenerationOptions();

      // Construir el prompt personalizado
      final prompt = _buildPrompt(profile, opts);

      // Generar contenido con Gemini
      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);

      if (response.text == null || response.text!.isEmpty) {
        throw Exception('La IA no generó ninguna respuesta');
      }

      // Parsear la respuesta JSON
      final recipes = _parseRecipes(response.text!);
      return recipes;
    } catch (e) {
      throw Exception('Error al generar recetas con IA: $e');
    }
  }

  /// Construye el prompt para Gemini
  String _buildPrompt(UserProfile profile, RecipeGenerationOptions options) {
    final objectiveText = profile.objective.displayName;
    final count = options.numberOfRecipes;
    final focusSuffix = options.promptSuffix;

    return '''
$systemPrompt

$recipeTemplate

Usuario:
- Objetivo: $objectiveText
- Altura: ${profile.height}cm
- Peso: ${profile.weight}kg
- Nivel de actividad física: ${profile.physicalActivity}/5
- Comidas por día: ${profile.meals}

Enfoque especial: $focusSuffix

Genera exactamente $count recetas saludables y realistas adaptadas a estos datos.

IMPORTANTE: Responde ÚNICAMENTE con un array JSON válido, sin texto adicional. El formato debe ser exactamente:

[
  {
    "title": "Nombre de la receta",
    "ingredients": ["ingrediente 1", "ingrediente 2", "ingrediente 3"],
    "instructions": ["paso 1", "paso 2", "paso 3"],
    "calories": 500,
    "macronutrient": "Proteínas: 30g, Carbohidratos: 50g, Grasas: 15g"
  }
]

Asegúrate de que:
- Las calorías sean apropiadas para el objetivo del usuario
- Los ingredientes sean fáciles de conseguir en cualquier supermercado
- Las instrucciones sean claras y concisas
- Los macronutrientes estén balanceados según el objetivo
''';
  }

  /// Parsea la respuesta de Gemini a una lista de recetas
  List<Map<String, dynamic>> _parseRecipes(String responseText) {
    try {
      // Limpiar la respuesta (eliminar markdown si existe)
      String cleanText = responseText.trim();

      // Buscar el JSON en la respuesta
      final jsonStart = cleanText.indexOf('[');
      final jsonEnd = cleanText.lastIndexOf(']');

      if (jsonStart == -1 || jsonEnd == -1) {
        throw Exception('No se encontró un JSON válido en la respuesta');
      }

      cleanText = cleanText.substring(jsonStart, jsonEnd + 1);

      // Parsear el JSON
      final List<dynamic> parsed = json.decode(cleanText);

      return parsed.cast<Map<String, dynamic>>();
    } catch (e) {
      throw Exception('Error al parsear las recetas: $e. Respuesta: $responseText');
    }
  }
}
