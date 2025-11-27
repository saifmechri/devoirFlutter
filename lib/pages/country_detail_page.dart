import 'package:flutter/material.dart';
import '../models/country.dart';

class CountryDetailPage extends StatelessWidget {
  final Country country;

  const CountryDetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(country.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  country.flagAsset,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, st) {
                    return Image.asset('assets/images/Tunisia_Big.png', height: 200, fit: BoxFit.cover);
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_city),
                title: Text(country.capital),
                subtitle: const Text('Capitale'),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.people),
                title: Text(country.population),
                subtitle: const Text('Population'),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.square_foot),
                title: Text(country.area),
                subtitle: const Text('Superficie'),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.language),
                title: Text(country.languages.join(', ')),
                subtitle: const Text('Langue(s) officielle(s)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
