import 'package:flutter/material.dart';
import 'dart:convert';
import '../models/user.dart';

class Exo3Screen extends StatefulWidget {
  const Exo3Screen({super.key});

  @override
  State<Exo3Screen> createState() => _Exo3ScreenState();
}

class _Exo3ScreenState extends State<Exo3Screen> {
  final _idCtrl = TextEditingController(text: '1');
  final _nameCtrl = TextEditingController(text: 'Bousso');
  final _emailCtrl = TextEditingController(text: 'ballybousso@gmail.com');

  String _jsonResult = '';

  void _convertir() {
    final user = User(
      id: int.tryParse(_idCtrl.text) ?? 0,
      name: _nameCtrl.text,
      email: _emailCtrl.text,
    );
    setState(() {
      _jsonResult = const JsonEncoder.withIndent('  ').convert(user.toJson());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 3 - Classe User'),
        backgroundColor: const Color.fromARGB(255, 33, 243, 33),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Remplir les champs du User :'),
            const SizedBox(height: 10),
            TextField(
              controller: _idCtrl,
              decoration: const InputDecoration(
                labelText: 'ID',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nom',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _convertir,
              child: const Text('Convertir en JSON'),
            ),
            const SizedBox(height: 16),
            if (_jsonResult.isNotEmpty)
              Text(
                _jsonResult,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 14),
              ),
          ],
        ),
      ),
    );
  }
}