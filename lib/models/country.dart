class Country {
  final String name;
  final String capital;
  final String population; // Keep as string for human readable values (e.g. "12.4 millions")
  final String area; // e.g. "163,610 km²"
  final List<String> languages;
  final String flagAsset; // path to local asset image

  Country({
    required this.name,
    required this.capital,
    required this.population,
    required this.area,
    required this.languages,
    required this.flagAsset,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    // Expecting fields: name, capital, population, area, languages (list), flagAsset
    return Country(
      name: json['name'] as String? ?? '',
      capital: json['capital'] as String? ?? '',
      population: json['population']?.toString() ?? '',
      area: json['area']?.toString() ?? '',
      languages: (json['languages'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      flagAsset: json['flagAsset'] as String? ?? 'assets/images/Tunisia_Big.png',
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'capital': capital,
        'population': population,
        'area': area,
        'languages': languages,
        'flagAsset': flagAsset,
      };
}
