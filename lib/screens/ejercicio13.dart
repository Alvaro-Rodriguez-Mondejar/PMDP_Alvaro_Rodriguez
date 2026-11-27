import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';
import 'menu_lateral.dart';

class Ejercicio13 extends StatefulWidget {
  const Ejercicio13({super.key});

  @override
  State<Ejercicio13> createState() => _Ejercicio13State();
}

class _Ejercicio13State extends State<Ejercicio13> {
  final Random random = Random();

  int puntos = 0;
  double x = 0;
  double y = 0;
  bool jugando = false;

  Timer? temporizador;

  void empezar() {
    setState(() {
      puntos = 0;
      jugando = true;
    });

    moverImagen();
  }

  void moverImagen() {
    temporizador?.cancel();

    setState(() {
      x = random.nextDouble() * 2 - 1;
      y = random.nextDouble() * 2 - 1;
    });

    temporizador = Timer(const Duration(seconds: 2), () {
      setState(() {
        puntos -= 2;
      });

      moverImagen();
    });
  }

  void pulsarImagen() {
    setState(() {
      puntos++;
    });

    moverImagen();
  }

  void parar() {
    temporizador?.cancel();

    setState(() {
      jugando = false;
    });
  }

  @override
  void dispose() {
    temporizador?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      appBar: AppBar(
        title: const Text('Ejercicio 13'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          Text(
            'Puntuación: $puntos',
            style: const TextStyle(fontSize: 25),
          ),

          Expanded(
            child: jugando
                ? Align(
                    alignment: Alignment(x, y),
                    child: GestureDetector(
                      onTap: pulsarImagen,
                      child: Image.asset(
                        'assets/images/diana.png',
                        width: 70,
                        height: 70,
                      ),
                    ),
                  )
                : const Center(
                    child: Text('Pulsa empezar para jugar'),
                  ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: empezar,
                child: const Text('Empezar'),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: parar,
                child: const Text('Parar'),
              ),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}