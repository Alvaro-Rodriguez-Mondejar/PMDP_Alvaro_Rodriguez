import 'package:flutter/material.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          const UserAccountsDrawerHeader(
            accountName: Text('Álvaro Rodríguez'),
            accountEmail: Text('GitHub: Alvaro-Rodriguez-Mondejar'),
          ),
          ListTile(
            title: const Text('Ejercicio 1'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej1');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 2'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej2');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 3'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej3');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 4'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej4');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 5'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej5');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 6'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej6');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 7'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej7');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 8'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej8');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 9'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej9');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 10'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej10');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 11'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej11');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 12'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej12');
            },
          ),
          ListTile(
            title: const Text('Ejercicio 13'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed('/ej13');
            },
          ),
        ],
      ),
    );
  }
}