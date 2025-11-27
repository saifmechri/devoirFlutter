import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../models/country.dart';
import 'country_detail_page.dart';

class CountriesPage extends StatelessWidget {
  const CountriesPage({super.key});

  Future<List<Country>> _loadCountries() async {
    final jsonString = await rootBundle.loadString('assets/json/countries.json');
    final data = json.decode(jsonString) as List<dynamic>;
    return data.map((e) => Country.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Pays'),
        leading: Builder(builder: (context) {
          return IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          );
        }),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              child: Image.asset('assets/images/globe.png', fit: BoxFit.contain),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // go back to welcome
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('À propos'),
              onTap: () {
                Navigator.of(context).pop();
                showAboutDialog(
                  context: context,
                  applicationName: 'Atlas Géographique',
                  applicationVersion: '1.0.0',
                  children: const [Text('Application d\'exemple pour l\'examen')],
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Quitter'),
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
      body: FutureBuilder<List<Country>>(
        future: _loadCountries(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }
          final countries = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(12.0),
            itemCount: countries.length,
            itemBuilder: (context, index) {
              final c = countries[index];
              return Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.symmetric(vertical: 8.0),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: ClipOval(
                      child: Image.asset(
                        c.flagAsset,
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, err, st) {
                          // If a flag is missing, use the Tunisia_Big.png placeholder.
                          // Replace assets/images/Tunisia_Big.png with your own placeholder image if desired.
                          return Image.asset('assets/images/Tunisia_Big.png', width: 44, height: 44, fit: BoxFit.cover);
                        },
                      ),
                    ),
                  ),
                  title: Text(c.name),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailPage(country: c)));
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
