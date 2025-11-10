# FitKitchen

**FitKitchen** es una aplicación de nutrición personalizada impulsada por IA que utiliza la API de Gemini para generar recetas saludables adaptadas a los objetivos de cada usuario.

## Características

- **Autenticación segura** con Supabase Auth
- **Perfil personalizado** con datos nutricionales del usuario
- **Generación de recetas con IA** usando Gemini (Google AI)
- **Base de datos en la nube** con Supabase
- **Arquitectura limpia** (Clean Architecture)
- **Gestión de estado** con Riverpod
- **Soporte para modo claro y oscuro**
- **Interfaz moderna y responsiva**

## Arquitectura

El proyecto sigue los principios de Clean Architecture, organizando el código en tres capas principales:

```
lib/
├── core/                 # Configuración y utilidades
│   ├── di/              # Inyección de dependencias (get_it)
│   └── errors/          # Manejo de errores
├── domain/              # Lógica de negocio
│   ├── entities/        # Entidades del dominio
│   ├── repositories/    # Interfaces de repositorios
│   └── usecases/        # Casos de uso
├── data/                # Capa de datos
│   ├── datasources/     # Fuentes de datos (Supabase, Gemini)
│   ├── models/          # Modelos DTO con freezed
│   └── repositories/    # Implementación de repositorios
└── presentation/        # Capa de presentación
    ├── features/        # Pantallas organizadas por funcionalidad
    ├── providers/       # Providers de Riverpod
    ├── routes/          # Rutas de navegación
    ├── themes/          # Temas personalizados
    └── widgets/         # Widgets reutilizables
```

## Requisitos Previos

- Flutter SDK 3.x o superior
- Dart SDK
- Una cuenta de Supabase
- Una API Key de Google Gemini

## Instalación

### 1. Instalar dependencias

```bash
flutter pub get
```

### 2. Configurar variables de entorno

El archivo `.env` ya está configurado con las credenciales proporcionadas.

### 3. Configurar la base de datos en Supabase

Ejecuta el script SQL `supabase_setup.sql` en el editor SQL de Supabase:

1. Ve a tu proyecto en [Supabase](https://supabase.com)
2. Navega a SQL Editor
3. Copia y pega el contenido de `supabase_setup.sql`
4. Ejecuta el script

### 4. Generar código con build_runner

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Ejecutar la aplicación

```bash
flutter run
```

## Flujo de la Aplicación

1. **Splash Screen** - Verifica la sesión activa
2. **Login/Register** - Autenticación con email y contraseña
3. **Onboarding** - Configuración inicial del perfil
4. **Home** - Pantalla principal con generación de recetas
5. **Recipe Detail** - Vista detallada de recetas
6. **Settings** - Configuración y cierre de sesión

## Tecnologías Utilizadas

- Flutter 3.x
- Supabase (Backend + Auth)
- Google Gemini API
- Riverpod (State Management)
- get_it (Dependency Injection)
- freezed + json_serializable
- **Hive (Base de Datos Local)** ✨

## Base de Datos

### Base de Datos Remota (Supabase)

#### Tabla `profiles`
- Datos personales y nutricionales del usuario
- objective: lose_weight | gain_weight | gain_muscle | maintain

#### Tabla `foodrecipes`
- Recetas generadas por la IA
- Incluye ingredientes, instrucciones, calorías y macronutrientes

### Base de Datos Local (Hive)

La aplicación implementa **Hive** para cache local con las siguientes características:

- **Cache automático**: Las recetas se guardan localmente al generarlas o consultarlas
- **Modo offline**: Si no hay conexión, la app muestra recetas desde cache
- **Sincronización inteligente**: Actualiza cache cuando hay conexión disponible
- **Estrategia cache-first**: Intenta obtener datos frescos de Supabase, si falla usa cache local

**Beneficios**:
- Funcionalidad offline completa
- Carga más rápida de recetas
- Menor consumo de datos
- Mejor experiencia de usuario

---

**FitKitchen** - Nutrición personalizada impulsada por IA 🍽️🤖
