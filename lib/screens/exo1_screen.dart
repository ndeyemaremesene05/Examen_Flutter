import 'package:flutter/material.dart';

int somme(List<int> nombres) {
  int total = 0;
  for (int n in nombres) {
    total += n;
  }
  return total;
}

class Exo1Screen extends StatefulWidget {
  const Exo1Screen({super.key});

  @override
  State<Exo1Screen> createState() => _Exo1ScreenState();
}

class _Exo1ScreenState extends State<Exo1Screen> {
  final _controller = TextEditingController();
  int? _resultat;

  void _calculer() {
    try {
      final parts = _controller.text.split(',');
      final nombres = parts.map((s) => int.parse(s.trim())).toList();
      setState(() {
        _resultat = somme(nombres);
      });
    } catch (e) {
      setState(() => _resultat = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Entrée invalide. Ex : 1, 2, 3, 4, 5')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 1 - Somme d\'une liste'),
        backgroundColor: const Color.fromARGB(255, 33, 243, 33),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Entrez des nombres séparés par des virgules :'),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: '1, 2, 3, 4',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _calculer,
              child: const Text('Calculer la somme'),
            ),
            const SizedBox(height: 20),
            if (_resultat != null)
              Text(
                'Résultat : $_resultat',
                style: const TextStyle(fontSize: 20),
              ),
          ],
        ),
      ),
    );
  }
}