import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'Atlas Géographique - application d\'exemple pour l\'examen. \n\nAffiche une liste de pays et leurs détails (capitale, population, superficie, langues).',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
