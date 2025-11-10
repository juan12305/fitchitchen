import 'package:flutter/material.dart';
import 'article_detail_page.dart';

/// Página de artículos nutricionales
class ArticlesPage extends StatelessWidget {
  const ArticlesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Artículos Nutricionales'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildArticleCard(
            context,
            'Los Beneficios de las Proteínas',
            'Descubre cómo las proteínas ayudan a construir músculo y mantener tu metabolismo activo.',
            'nutrition',
            5,
            'assets/images/protein.jpg',
          ),
          _buildArticleCard(
            context,
            'Carbohidratos: Buenos vs Malos',
            'Aprende a distinguir entre carbohidratos simples y complejos para optimizar tu energía.',
            'nutrition',
            7,
            'assets/images/carbs.jpg',
          ),
          _buildArticleCard(
            context,
            'Grasas Saludables para tu Corazón',
            'Las grasas no son el enemigo. Conoce cuáles son beneficiosas para tu salud cardiovascular.',
            'nutrition',
            6,
            'assets/images/fats.jpg',
          ),
          _buildArticleCard(
            context,
            'Hidratación: Más que Solo Agua',
            'La importancia de mantenerte hidratado y cómo hacerlo correctamente durante el día.',
            'wellness',
            4,
            'assets/images/water.jpg',
          ),
          _buildArticleCard(
            context,
            'Meal Prep: Planifica tus Comidas',
            'Consejos prácticos para preparar tus comidas de la semana y ahorrar tiempo.',
            'tips',
            8,
            'assets/images/meal_prep.jpg',
          ),
        ],
      ),
    );
  }

  Widget _buildArticleCard(
    BuildContext context,
    String title,
    String description,
    String category,
    int readTime,
    String imagePath,
  ) {
    // Contenido completo del artículo
    final fullContent = _getArticleContent(title);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ArticleDetailPage(
                title: title,
                content: fullContent,
                category: category,
                author: 'Dr. Nutrición',
                readTime: readTime,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 150,
              color: Colors.grey[300],
              child: const Center(
                child: Icon(Icons.article, size: 48, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildCategoryChip(category),
                      const Spacer(),
                      Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '$readTime min',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    final colors = {
      'nutrition': Colors.green,
      'wellness': Colors.blue,
      'tips': Colors.orange,
    };

    final labels = {
      'nutrition': 'Nutrición',
      'wellness': 'Bienestar',
      'tips': 'Consejos',
    };

    return Chip(
      label: Text(
        labels[category] ?? category,
        style: const TextStyle(fontSize: 11),
      ),
      backgroundColor: colors[category]?.withAlpha(51),
      labelStyle: TextStyle(color: colors[category]),
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
    );
  }

  String _getArticleContent(String title) {
    final articles = {
      'Los Beneficios de las Proteínas': '''
Las proteínas son macronutrientes esenciales que desempeñan un papel fundamental en la construcción y reparación de tejidos, la producción de enzimas y hormonas, y el mantenimiento de un sistema inmunológico saludable.

¿Por qué son importantes las proteínas?

1. Construcción muscular: Las proteínas son los bloques de construcción de los músculos. Después del ejercicio, tu cuerpo necesita proteínas para reparar y construir nuevo tejido muscular.

2. Control del apetito: Las proteínas te ayudan a sentirte satisfecho por más tiempo, lo que puede ser útil si estás tratando de perder peso.

3. Metabolismo: Tu cuerpo quema más calorías digiriendo proteínas que carbohidratos o grasas.

Fuentes de proteína de alta calidad:
- Carnes magras (pollo, pavo, res)
- Pescado y mariscos
- Huevos
- Lácteos (yogur griego, queso cottage)
- Legumbres (lentejas, garbanzos)
- Quinoa y otros granos enteros
- Frutos secos y semillas

¿Cuánta proteína necesitas?

La recomendación general es consumir entre 0.8 a 2.2 gramos de proteína por kilogramo de peso corporal, dependiendo de tu nivel de actividad física y objetivos.

Para una persona de 70 kg:
- Sedentario: 56-70g al día
- Activo: 84-112g al día
- Muy activo/Atleta: 112-154g al día

Distribución durante el día:

Es mejor distribuir tu consumo de proteínas a lo largo del día en lugar de concentrarlo en una sola comida. Intenta incluir 20-30g de proteína en cada comida principal.''',
      'Carbohidratos: Buenos vs Malos': '''
Los carbohidratos han sido injustamente demonizados en muchas dietas populares, pero la verdad es que no todos los carbohidratos son iguales. Entender la diferencia entre carbohidratos simples y complejos es clave para una nutrición óptima.

Carbohidratos Simples (a limitar):

Estos se digieren rápidamente y causan picos de azúcar en sangre:
- Azúcar refinada
- Dulces y postres
- Refrescos y bebidas azucaradas
- Pan blanco
- Arroz blanco
- Pasta refinada

Carbohidratos Complejos (a priorizar):

Estos se digieren lentamente y proporcionan energía sostenida:
- Granos enteros (avena, quinoa, arroz integral)
- Legumbres (frijoles, lentejas)
- Vegetales con almidón (batatas, calabaza)
- Frutas enteras (no jugos)
- Verduras

Beneficios de los carbohidratos complejos:

1. Energía sostenida: Te mantienen energizado por más tiempo
2. Fibra: Mejoran la digestión y la salud intestinal
3. Nutrientes: Ricos en vitaminas, minerales y antioxidantes
4. Control del azúcar: Evitan picos y caídas bruscas de glucosa

Timing de carbohidratos:

- Pre-entrenamiento: Carbohidratos simples para energía rápida
- Post-entrenamiento: Combinación de simples y complejos para recuperación
- Resto del día: Enfócate en carbohidratos complejos

La clave no es eliminar los carbohidratos, sino elegir las fuentes correctas y consumirlos en las cantidades adecuadas para tus necesidades energéticas.''',
      'Grasas Saludables para tu Corazón': '''
Durante años, las grasas fueron consideradas el enemigo de una dieta saludable. Sin embargo, ahora sabemos que ciertas grasas son esenciales para la salud, especialmente para el corazón.

Tipos de grasas:

Grasas Buenas (insaturadas):

1. Grasas monoinsaturadas:
   - Aceite de oliva
   - Aguacates
   - Nueces (almendras, cacahuates)
   - Aceitunas

2. Grasas poliinsaturadas (Omega-3 y Omega-6):
   - Pescados grasos (salmón, atún, sardinas)
   - Nueces de nogal
   - Semillas de chía y linaza
   - Aceite de pescado

Grasas a evitar (trans y saturadas en exceso):
- Comida frita
- Productos procesados
- Margarina
- Bollería industrial
- Carnes procesadas

Beneficios de las grasas saludables:

1. Salud cardiovascular: Reducen el colesterol LDL ("malo") y aumentan el HDL ("bueno")
2. Función cerebral: El cerebro está compuesto en un 60% de grasa
3. Absorción de vitaminas: Las vitaminas A, D, E y K son liposolubles
4. Saciedad: Te ayudan a sentirte lleno
5. Antiinflamatorio: Especialmente los omega-3

¿Cuánta grasa necesitas?

Las grasas deben representar aproximadamente el 20-35% de tu ingesta calórica total. Para una dieta de 2000 calorías, esto equivale a 44-78 gramos de grasa al día.

Consejos prácticos:
- Come pescado graso 2-3 veces por semana
- Usa aceite de oliva extra virgen para cocinar
- Añade aguacate a tus ensaladas
- Come un puñado de nueces como snack
- Incluye semillas en batidos o yogur''',
      'Hidratación: Más que Solo Agua': '''
El agua es esencial para la vida, pero la hidratación óptima va más allá de simplemente beber 8 vasos al día. Tu cuerpo está compuesto por aproximadamente 60% de agua, y cada sistema depende de ella.

¿Por qué es tan importante la hidratación?

1. Rendimiento físico: Incluso una deshidratación leve (2% del peso corporal) puede afectar significativamente tu rendimiento
2. Función cognitiva: La deshidratación afecta la concentración, memoria y estado de ánimo
3. Regulación de temperatura: El agua ayuda a mantener tu temperatura corporal estable
4. Digestión: Necesaria para la digestión adecuada y prevención de estreñimiento
5. Salud de la piel: Mantiene la piel hidratada y elástica

¿Cuánta agua necesitas?

La recomendación general de "8 vasos al día" es un buen punto de partida, pero tus necesidades pueden variar según:
- Peso corporal
- Nivel de actividad
- Clima
- Estado de salud

Fórmula básica: 30-35 ml por kg de peso corporal
Para una persona de 70 kg: 2.1 - 2.45 litros al día

Aumenta tu consumo si:
- Haces ejercicio intenso
- Estás en clima cálido
- Estás enfermo
- Estás embarazada o lactando

Señales de deshidratación:
- Orina oscura
- Sed excesiva
- Fatiga
- Mareos
- Dolor de cabeza
- Boca seca

Más allá del agua:

También puedes hidratarte con:
- Infusiones sin azúcar
- Agua de coco
- Frutas ricas en agua (sandía, melón)
- Verduras (pepino, lechuga)
- Caldos y sopas

Evita la deshidratación por:
- Alcohol (es diurético)
- Cafeína en exceso
- Bebidas azucaradas (no hidratan eficientemente)''',
      'Meal Prep: Planifica tus Comidas': '''
El meal prep o preparación anticipada de comidas es una estrategia efectiva para comer saludable, ahorrar tiempo y dinero, y mantener tus objetivos nutricionales.

Beneficios del Meal Prep:

1. Ahorro de tiempo: Cocina una vez, come toda la semana
2. Control de porciones: Sabes exactamente qué y cuánto comes
3. Ahorro económico: Compras al mayoreo y reduces desperdicios
4. Menos tentación: Siempre tienes comida saludable lista
5. Reducción de estrés: No tienes que decidir qué comer cada día

Pasos para un Meal Prep exitoso:

1. Planifica tu menú:
   - Elige 3-4 recetas para la semana
   - Balancea proteínas, carbohidratos y vegetales
   - Considera tus preferencias y restricciones

2. Haz tu lista de compras:
   - Revisa tu despensa
   - Compra ingredientes frescos
   - Busca ofertas y productos de temporada

3. Prepara los ingredientes:
   - Lava y corta vegetales
   - Marina proteínas
   - Cocina granos (arroz, quinoa)
   - Prepara salsas y aderezos

4. Cocina en lotes:
   - Usa múltiples métodos (horno, estufa, olla de cocción lenta)
   - Cocina proteínas juntas
   - Prepara varios vegetales al mismo tiempo

5. Almacena correctamente:
   - Usa contenedores herméticos
   - Etiqueta con fecha
   - Refrigera (3-4 días) o congela (2-3 meses)

Recetas ideales para Meal Prep:

- Bowls de proteína con vegetales
- Ensaladas (adereza justo antes de comer)
- Guisos y estofados
- Proteínas asadas (pollo, pescado)
- Overnight oats
- Muffins de huevo
- Chili o curry
- Pasta con vegetales

Consejos profesionales:

- Dedica 2-3 horas un domingo
- Invierte en buenos contenedores
- No prepares TODO: algunos alimentos frescos son mejor
- Congela porciones individuales
- Rota tus recetas para no aburrirte
- Prep también snacks saludables

Errores comunes a evitar:

1. Preparar demasiado la primera vez
2. No variar las recetas
3. Cocinar alimentos que no te gustan
4. Mal almacenamiento
5. No considerar el tiempo de recalentamiento

Comienza simple:
- Semana 1: Solo prep de proteínas
- Semana 2: Añade granos
- Semana 3: Incluye vegetales
- Semana 4: Comidas completas

El meal prep es una habilidad que mejora con la práctica. ¡No te desanimes si las primeras veces no son perfectas!''',
    };

    return articles[title] ?? 'Contenido del artículo no disponible.';
  }
}
