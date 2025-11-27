import 'package:flutter/material.dart';

class CountryDetailPage extends StatelessWidget {
  static const String routeName = '/countryDetail';
  final Map<String, String> country;

  const CountryDetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(country['nom'] ?? ''),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                country['flag'] ?? '',
                height: 180,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, st) {
                  // If the asset cannot be decoded or is missing, show a neutral placeholder
                  return Container(
                    height: 180,
                    color: Colors.yellow.shade200,
                    child: const Center(
                      child: Icon(Icons.flag, size: 56, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            _InfoCard(
              icon: Icons.location_city,
              label: 'Capitale',
              value: country['capitale'] ?? '',
            ),
            const SizedBox(height: 8),
            _InfoCard(
              icon: Icons.people,
              label: 'Population',
              value: country['population'] ?? '',
            ),
            const SizedBox(height: 8),
            _InfoCard(
              icon: Icons.public,
              label: 'Superficie',
              value: country['superficie'] ?? '',
            ),
            const SizedBox(height: 8),
            _InfoCard(
              icon: Icons.language,
              label: 'Langue(s) officielle(s)',
              value: country['langues'] ?? '',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(icon, size: 28, color: Colors.blueGrey),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: TextStyle(color: Colors.green[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
