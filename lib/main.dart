// lib/main.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import screens
import 'package:carevibe/screens/login_screen.dart';
import 'package:carevibe/screens/dashboard_screen.dart';
import 'package:carevibe/screens/devices_screen.dart';
import 'package:carevibe/screens/alerts_log_screen.dart';
import 'package:carevibe/screens/medication_screen.dart';

// Uncomment and configure if you have firebase_options.dart
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Uncomment below if you have firebase_options.dart
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareVibe',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: const Color(0xFF3B82F6),
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.grey[800],
          elevation: 1,
          titleTextStyle: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
          iconTheme: IconThemeData(color: Colors.grey[700]),
        ),
        textTheme: TextTheme(
          displayLarge: GoogleFonts.inter(fontSize: 57, fontWeight: FontWeight.normal, color: Colors.black),
          displayMedium: GoogleFonts.inter(fontSize: 45, fontWeight: FontWeight.normal, color: Colors.black),
          displaySmall: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.normal, color: Colors.black),
          headlineLarge: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black),
          headlineMedium: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black),
          headlineSmall: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
          titleLarge: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
          titleMedium: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          titleSmall: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
          bodyLarge: GoogleFonts.ptSans(fontSize: 16, color: Colors.black87),
          bodyMedium: GoogleFonts.ptSans(fontSize: 14, color: Colors.black87),
          bodySmall: GoogleFonts.ptSans(fontSize: 12, color: Colors.black54),
          labelLarge: GoogleFonts.ptSans(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          labelMedium: GoogleFonts.ptSans(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey[700]),
          labelSmall: GoogleFonts.ptSans(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.grey[500]),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3B82F6),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
            textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
            elevation: 3,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(color: Color(0xFF3B82F6), width: 2.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          labelStyle: GoogleFonts.ptSans(color: Colors.grey[600]),
          hintStyle: GoogleFonts.ptSans(color: Colors.grey[400]),
        ),
        cardTheme: const CardTheme(
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
          ),
          elevation: 2,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/devices': (context) => const DevicesScreen(),
        '/alerts_log': (context) => const AlertsLogScreen(),
        '/medication': (context) => const MedicationScreen(),
      },
    );
  }
}
