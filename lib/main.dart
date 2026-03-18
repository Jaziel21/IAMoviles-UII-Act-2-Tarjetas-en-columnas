import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'LasPaginas/pantalla_tarjetas.dart'; // Importamos la pantalla de tarjetas

void main() => runApp(const LibreriaAJMG());

class LibreriaAJMG extends StatelessWidget {
  const LibreriaAJMG({super.key});

  @override
  Widget build(BuildContext context) {
    // Paleta de colores "Exótica" y "Bonita"
    const Color primaryColor = Color(0xFF4A0072); // Un púrpura profundo y rico
    const Color accentColor = Color(0xFFFFD700); // Dorado como acento

    final TextTheme appTextTheme = TextTheme(
      displayLarge: GoogleFonts.playfairDisplay(fontSize: 57, fontWeight: FontWeight.bold, color: primaryColor),
      titleLarge: GoogleFonts.montserrat(fontSize: 22, fontWeight: FontWeight.w600, color: primaryColor),
      bodyMedium: GoogleFonts.montserrat(fontSize: 14, color: Colors.black87),
      labelLarge: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.w500),
    );

    final ThemeData theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: accentColor,
        brightness: Brightness.light,
        surface: const Color(0xFFFFF8E1), // Un fondo crema muy pálido
      ),
      textTheme: appTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white, // Color del texto y los iconos en la AppBar
        titleTextStyle: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: primaryColor,
          textStyle: GoogleFonts.montserrat(fontWeight: FontWeight.bold),
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Librería AJMG',
      theme: theme,
      home: const PantallaTarjetas(), // La única pantalla ahora es el catálogo
    );
  }
}
