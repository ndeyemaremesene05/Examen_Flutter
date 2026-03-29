import 'package:flutter/material.dart';

class Exo2Screen extends StatelessWidget {
  const Exo2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Application Flutter'),
        backgroundColor: const Color.fromARGB(255, 33, 243, 33),
      ),
      body: Column(
        children: [
          const Text('Bienvenue'),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Bonjour Flutter')),
              );
            },
            child: const Text('Cliquer'),
          ),
        ],
      ),
    );
  }
}