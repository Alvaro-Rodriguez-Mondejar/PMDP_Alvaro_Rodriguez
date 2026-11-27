import 'package:flutter/material.dart';
import 'dart:math';
import 'menu_lateral.dart';

class Ejercicio12 extends StatefulWidget {
  const Ejercicio12({super.key});

  @override
  State<Ejercicio12> createState() => _Ejercicio12State();
}

class _Ejercicio12State extends State<Ejercicio12> {
  final Random random = Random();

  Color color = Colors.white;

  void cambiarColor() {
    setState(() {
      color = Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      appBar: AppBar(
        title: const Text('Ejercicio 12'),
      ),
      backgroundColor: color,
      body: Center(
        child: ElevatedButton(
          onPressed: cambiarColor,
          child: const Text('Cambiar color'),
        ),
      ),
    );
  }
}