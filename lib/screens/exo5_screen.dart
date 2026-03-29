import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Exo5Screen extends StatefulWidget {
  const Exo5Screen({super.key});

  @override
  State<Exo5Screen> createState() => _Exo5ScreenState();
}

class _Exo5ScreenState extends State<Exo5Screen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _message = '';

  Future<void> _creerCompte() async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
      setState(() => _message = 'Compte créé avec succès !');
    } catch (e) {
      setState(() => _message = 'Erreur : ${e.toString()}');
    }
  }

  Future<void> _seConnecter() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailCtrl.text,
        password: _passwordCtrl.text,
      );
      setState(() => _message = 'Connecté en tant que : ${_emailCtrl.text}');
    } catch (e) {
      setState(() => _message = 'Erreur : ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercice 5 - Firebase Auth'),
      backgroundColor: const Color.fromARGB(255, 33, 243, 33),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Mot de passe',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _creerCompte,
              child: const Text('Créer un compte'),
            ),
            ElevatedButton(
              onPressed: _seConnecter,
              child: const Text('Se connecter'),
            ),
            const SizedBox(height: 16),
            Text(_message),
            
          ],
        ),
      ),
    );
  }
}