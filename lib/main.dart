import 'package:flutter/material.dart';
import 'screens/exo1_screen.dart';
import 'screens/exo2_screen.dart';
import 'screens/exo3_screen.dart';
import 'screens/exo4_screen.dart';
import 'screens/exo5_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen Flutter',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Examen Flutter / Dart'),
          backgroundColor: const Color.fromARGB(255, 33, 243, 33),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Exercice 1 : Somme d\'une liste'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exo1Screen()),
            ),
          ),
         
          ListTile(
            title: const Text('Exercice 2 : Interface Flutter'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exo2Screen()),
            ),
          ),
          ListTile(
            title: const Text('Exercice 3 : Classe User + JSON'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exo3Screen()),
            ),
          ),
        
          ListTile(
            title: const Text('Exercice 4 : API REST - Posts'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exo4Screen()),
            ),
          ),
          ListTile(
            title: const Text('Exercice 5 : Firebase Auth'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Exo5Screen()),
            ),
          ),
        ],
      ),
    );
  }
}