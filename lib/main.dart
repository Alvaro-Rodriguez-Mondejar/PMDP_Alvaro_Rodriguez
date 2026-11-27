import 'package:flutter/material.dart';
import 'screens/screens.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad resumen tema 1',

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey.shade200,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
          bodyLarge: TextStyle(
            fontSize: 20,
            color: Colors.black87,
          ),
          titleLarge: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const Inicio(),
        '/ej1': (context) => const DatosPersonales(),
        '/ej2': (context) => const Perfil(),
        '/ej3': (context) => const Miniaturas(),
        '/ej4': (context) => const Iconos(),
        '/ej5': (context) => const Galeria(),
        '/ej6': (context) => const Textos(),
        '/ej7': (context) => const ImagenesRepetidas(),
        '/ej8': (context) => const DisenoResponsive(),
        '/ej9': (context) => const RetoHeader(),
        '/ej10': (context) => const Ejercicio10(),
        '/ej11': (context) => const Ejercicio11(),
        '/ej12': (context) => const Ejercicio12(),
        '/ej13': (context) => const Ejercicio13(),
      },
    );
  }
}