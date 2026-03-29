import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Exo4Screen extends StatefulWidget {
  const Exo4Screen({super.key});

  @override
  State<Exo4Screen> createState() => _Exo4ScreenState();
}

class _Exo4ScreenState extends State<Exo4Screen> {
  List posts = [];

  @override
  void initState() {
    super.initState();
    chargerPosts();
  }

  Future<void> chargerPosts() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );
    setState(() {
      posts = jsonDecode(response.body);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        backgroundColor: const Color.fromARGB(255, 33, 243, 33),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(posts[index]['title']),
          );
        },
      ),
    );
  }
}