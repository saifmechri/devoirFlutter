Atlas Geo - projet Flutter minimal pour l'examen

Description
-
Ce projet Flutter est une application d'exemple "Atlas Géographique" qui présente une WelcomePage, une liste des pays (chargée depuis un fichier JSON local) et une page de détails pour chaque pays.

Structure importante
- `lib/main.dart` : point d'entrée
- `lib/pages/welcome_page.dart` : page d'accueil
- `lib/pages/countries_page.dart` : liste des pays + Drawer
- `lib/pages/country_detail_page.dart` : détails d'un pays
- `lib/models/country.dart` : modèle `Country` et `Country.fromJson`
- `assets/json/countries.json` : fichier JSON local (exemple inclus)
- `assets/images/globe.png` : image de bienvenue (remplacer par l'image fournie)
- `assets/images/Tunisia_Big.png` : grand drapeau (placeholder/à remplacer)
- `assets/images/flags/` : autres petits drapeaux (optionnel)

Comment lancer
1. Copier les images fournies dans :
   - `assets/images/globe.png`
   - `assets/images/Tunisia_Big.png`
   - (optionnel) `assets/images/flags/*.png`

2. (Optionnel) Remplacer le JSON `assets/json/countries.json` par le JSON exact demandé pour l'examen.

3. Dans le terminal, à la racine du projet :
```powershell
flutter pub get
flutter run
```

Notes
- Le code utilise `rootBundle.loadString('assets/json/countries.json')` pour charger les données localement.
- Si un drapeau est absent, l'application utilise `assets/images/Tunisia_Big.png` comme image de secours. Remplacez ce fichier par une image placeholder générique si vous préférez.

Si vous me fournissez le JSON exact (le contenu demandé dans l'énoncé), je le collerai et l'enregistrerai dans `assets/json/countries.json` en remplacement de l'exemple.
# atlas_geo_saif

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
