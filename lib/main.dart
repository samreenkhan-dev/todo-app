import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'providers/task_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- Supabase Initialization ---
  await dotenv.load(fileName: ".env");

  // 2. Phir variables access karke Supabase initialize karein
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Palette: Minimalist Rose & Slate (Option 3) ---
    const Color primaryColor = Color(0xffE11D48);    // Rose Crimson (Main buttons/actions)
    const Color backgroundColor = Color(0xffFFF1F2); // Pale Rose (Scaffold background)
    const Color surfaceColor = Colors.white;         // Cards/Items background

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Productivity Blueprint',

      theme: ThemeData(
        useMaterial3: true,
        // Yahan maine background color ko rose-white kar diya hai taake palette match kare
        scaffoldBackgroundColor: backgroundColor,

        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          surface: surfaceColor,
        ),

        // Default text theme for a premium feel
        textTheme: const TextTheme(
          headlineMedium: TextStyle(color: Color(0xff4C0519), fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: Color(0xff881337)),
        ),
      ),

      home: const HomeScreen(),
    );
  }
}