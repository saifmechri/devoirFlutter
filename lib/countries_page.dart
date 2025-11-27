import 'package:flutter/material.dart';
import 'countries_data.dart';
import 'welcome_page.dart';
import 'about_page.dart';
import 'country_detail_page.dart';

class CountriesPage extends StatelessWidget {
  const CountriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Pays')),
      drawer: _AtlasDrawer(),
      body: ListView.separated(
        padding: const EdgeInsets.all(12.0),
        itemCount: countriesData.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final country = countriesData[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.transparent,
                child: ClipOval(
                  child: Image.asset(
                    country['flag']!,
                    width: 44,
                    height: 44,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, st) {
                      // Fallback when the asset is missing or invalid: show a flag icon
                      return const Icon(Icons.flag, size: 28, color: Colors.grey);
                    },
                  ),
                ),
              ),
              title: Text(country['nom']!),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(context, CountryDetailPage.routeName, arguments: country);
              },
            ),
          );
        },
      ),
    );
  }
}

class _AtlasDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text('Atlas Géographique'),
            accountEmail: const Text('Examen Mobile'),
            currentAccountPicture: const CircleAvatar(child: Icon(Icons.public)),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () {
              final navigator = Navigator.of(context);
              navigator.pop();
              navigator.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const WelcomePage()), (route) => false);
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('À propos'),
            onTap: () {
              final navigator = Navigator.of(context);
              navigator.pop();
              navigator.push(MaterialPageRoute(builder: (_) => const AboutPage()));
            },
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text('Quitter'),
            onTap: () async {
              final navigator = Navigator.of(context);
              final res = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Quitter'),
                  content: const Text('Voulez-vous quitter ?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Non')),
                    TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Oui')),
                  ],
                ),
              );
              navigator.pop();
              if (res == true) {
                // Simuler fermeture : revenir à l'écran précédent après fermeture du drawer
                navigator.maybePop();
              }
            },
          ),
        ],
      ),
    );
  }
}
