import 'package:flutter/material.dart';

import 'home.dart';
import 'login.dart';

class ShrineApp extends StatelessWidget {
  const ShrineApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shrine',

      // 🔥 Dark mode aktif
      themeMode:
          ThemeMode.dark, // ganti ke ThemeMode.system jika mau ikut sistem

      // 🌞 Light theme (opsional, tapi tetap disiapkan)
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
      ),

      // 🌙 Dark theme utama
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,

        colorScheme: const ColorScheme.dark(
          primary: Colors.pinkAccent,
          secondary: Colors.amberAccent,
          surface: Color(0xFF1E1E1E),
          background: Color(0xFF121212),
        ),

        // 📝 Text theme (dipakai Home & Login)
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
          titleSmall: TextStyle(
            fontSize: 14,
            color: Colors.white60,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),

        // 🔘 Button styling (biar konsisten)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 8,
            shape: BeveledRectangleBorder(
              borderRadius: BorderRadius.circular(7),
            ),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            shape: BeveledRectangleBorder(
              borderRadius: BorderRadius.circular(7),
            ),
          ),
        ),
      ),

      // 🚦 Routing
      initialRoute: '/login',
      routes: {
        '/login': (BuildContext context) => const LoginPage(),
        '/': (BuildContext context) => const HomePage(),
      },
    );
  }
}
