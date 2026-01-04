import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/storage_service.dart';
import 'services/network_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize local storage
  await StorageService.init();
  
  // Initialize with sample data if needed
  await StorageService.initializeSampleData();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NetworkService(),
      child: MaterialApp(
        title: 'Offline Quiz App',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark, // Force dark theme
        darkTheme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: const Color(0xFF0D0D0D), // Near-black
          colorScheme: ColorScheme.dark(
            primary: const Color(0xFF6366F1), // Indigo
            secondary: const Color(0xFF14B8A6), // Teal
            tertiary: const Color(0xFF8B5CF6), // Violet
            surface: const Color(0xFF1A1A1A), // Dark grey for cards
            background: const Color(0xFF0D0D0D), // Near-black
            error: const Color(0xFFEF4444),
            onPrimary: Colors.white,
            onSecondary: Colors.white,
            onSurface: const Color(0xFFE5E5E5), // High contrast text
            onBackground: const Color(0xFFE5E5E5),
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 2,
            backgroundColor: Color(0xFF1A1A1A),
            foregroundColor: Color(0xFFE5E5E5),
          ),
          cardTheme: const CardThemeData(
            elevation: 4,
            color: Color(0xFF1A1A1A), // Dark grey cards
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              elevation: 2,
              padding: const EdgeInsets.symmetric(vertical: 12),
              backgroundColor: const Color(0xFF6366F1), // Indigo
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFF262626),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF404040)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF404040)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF6366F1), width: 2),
            ),
            labelStyle: const TextStyle(color: Color(0xFFE5E5E5)),
            hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Color(0xFFE5E5E5)),
            bodyMedium: TextStyle(color: Color(0xFFE5E5E5)),
            bodySmall: TextStyle(color: Color(0xFFD1D5DB)),
            headlineLarge: TextStyle(color: Color(0xFFE5E5E5)),
            headlineMedium: TextStyle(color: Color(0xFFE5E5E5)),
            headlineSmall: TextStyle(color: Color(0xFFE5E5E5)),
            titleLarge: TextStyle(color: Color(0xFFE5E5E5)),
            titleMedium: TextStyle(color: Color(0xFFE5E5E5)),
            titleSmall: TextStyle(color: Color(0xFFE5E5E5)),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
