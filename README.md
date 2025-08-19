# Background Color Generator

An AI-powered Flutter application that generates beautiful background colors based on textual descriptions using Google's Gemini AI through Firebase.

## Features

- **AI-Powered Color Generation**: Uses Google Gemini AI to interpret mood, feelings, and concepts into meaningful colors
- **Real-time Background Updates**: Dynamically changes the app's background color based on AI responses
- **Smooth State Management**: Implements BLoC pattern with persistent color states during loading
- **Responsive UI**: Automatically adjusts text colors for optimal contrast
- **Firebase Integration**: Leverages Firebase AI services for reliable AI processing

## Architecture

The project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── app.dart                          # Main app configuration
├── main.dart                         # Entry point with Firebase initialization
├── firebase_options.dart             # Firebase configuration
├── core/
│   └── di/
│       └── app_dependency_injection.dart  # Dependency injection setup
└── features/
    ├── app_router.dart               # Navigation configuration
    └── home/
        ├── data_sources/             # External data layer
        │   ├── gemini_data_source.dart
        │   └── gemini_data_source_impl.dart
        ├── repositories/             # Data repository layer
        │   ├── color_repository.dart
        │   └── color_repository_impl.dart
        └── presentation/             # UI layer
            ├── blocs/               # State management
            │   └── bg_color/
            │       ├── bg_color_cubit.dart
            │       └── bg_color_state.dart
            ├── pages/               # Screen widgets
            │   └── home_page.dart
            └── widgets/             # Reusable UI components
                └── app_text_form_field.dart
```

## Technology Stack

- **Flutter**: Cross-platform mobile development framework
- **Firebase**: Backend services and AI integration
- **Google Gemini AI**: Advanced language model for color interpretation
- **BLoC Pattern**: State management with `flutter_bloc`
- **StreamController**: For persistent background color management
- **Go Router**: Declarative navigation
- **RxDart**: Reactive programming utilities

## How It Works

### 1. User Input Processing

- User enters a descriptive prompt (e.g., "peaceful sunset", "energetic morning")
- Input validation ensures meaningful prompts

### 2. AI Color Generation

```dart
// The app sends a structured prompt to Gemini AI
final colorPrompt = '''
Based on the following prompt, generate a single hex color code that best represents the mood, feeling, or concept described:

Prompt: "$userInput"

Rules:
- Return ONLY the hex color code (e.g., #FF5733)
- Choose colors that emotionally match the prompt
- Use vibrant, meaningful colors
''';
```

### 3. State Management Flow

```
[User Input] → [BgColorCubit] → [Repository] → [Gemini AI]
     ↓              ↓               ↓              ↓
[UI Update] ← [StreamController] ← [Data Source] ← [AI Response]
```

### 4. Background Color Persistence

- Uses `StreamController<Color>` to maintain current color during loading states
- Prevents UI flickering when new requests are processing
- Ensures smooth user experience

## Getting Started

### Prerequisites

- Dart SDK (^3.8.1)
- Firebase project with AI services enabled
- Android Studio / VS Code
- Physical device or emulator

### Firebase Setup

1. **Create a Firebase Project**

   ```bash
   # Install Firebase CLI
   npm install -g firebase-tools

   # Login to Firebase
   firebase login
   ```

2. **Install FlutterFire CLI**

   ```bash
   dart pub global activate flutterfire_cli
   ```

3. **Configure Firebase for your Flutter project**

   ```bash
   # Navigate to your project directory
   cd cloud_walk

   # Configure Firebase
   flutterfire configure
   ```

   - Select your Firebase project
   - Choose platforms (iOS, Android)
   - This will generate `firebase_options.dart` and update configuration files

4. **Enable Firebase AI in Firebase Console**
   - Go to [Firebase Console](https://console.firebase.google.com)
   - Select your project
   - Navigate to "Build" → "Firebase AI"
   - Enable Gemini AI services

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/tyncmn/BackgroundColorGenerated.git
   cd cloud_walk
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

## Key Components

### BgColorCubit

Manages the color generation state with persistent background colors:

```dart
class BgColorCubit extends Cubit<BgColorState> {
  final StreamController<Color> _backgroundColorController;

  Stream<Color> get backgroundColorStream => _backgroundColorController.stream;

  Future<void> generateColor(String prompt) async {
    emit(BgColorLoading());
    try {
      final color = await _colorRepository.generateColorFromPrompt(prompt);
      _backgroundColorController.add(color); // Persistent color update
      emit(BgColorChanged(color));
    } catch (e) {
      emit(BgColorError(e.toString()));
    }
  }
}
```

### Gemini Integration

Processes natural language into hex color codes:

```dart
class GeminiDataSourceImpl implements GeminiDataSource {
  late final GenerativeModel _model;

  @override
  Future<Color> generateColorFromPrompt(String prompt) async {
    final response = await _model.generateContent([Content.text(colorPrompt)]);
    final hexColor = extractHexColor(response.text);
    return Color(int.parse(hexColor.substring(1), radix: 16) | 0xFF000000);
  }
}
```

## UI Features

- **Dynamic Background**: Real-time color changes based on AI responses
- **Contrast Optimization**: Automatic text color adjustment for readability
- **Loading States**: Visual feedback during AI processing
- **Error Handling**: User-friendly error messages
- **Responsive Design**: Adapts to different screen sizes

## State Management

The app uses a hybrid approach:

- **BLoC Pattern**: For request lifecycle and error handling
- **StreamController**: For persistent UI state (background colors)
- **Dependency Injection**: Clean separation of concerns

## Dependencies

```yaml
dependencies:
  flutter_bloc: ^9.1.1 # State management
  firebase_core: ^4.0.0 # Firebase core services
  firebase_ai: ^3.0.0 # Gemini AI integration
  go_router: ^16.1.0 # Navigation
  rxdart: ^0.28.0 # Reactive programming

dev_dependencies:
  flutter_test: ^3.0.0 # Testing framework
  flutter_lints: ^5.0.0 # Code analysis
```
