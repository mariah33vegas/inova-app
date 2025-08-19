import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'widgets/inherited_cart.dart';

void main() {
  runApp(const InovaApp());
}

class InovaApp extends StatelessWidget {
  const InovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF222222)),
      useMaterial3: true,
      textTheme: GoogleFonts.manropeTextTheme(),
    );
    return Cart(
      child: MaterialApp(
        title: 'Inova Interiors',
        debugShowCheckedModeBanner: false,
        theme: theme,
        home: const HomeScreen(),
      ),
    );
  }
}
