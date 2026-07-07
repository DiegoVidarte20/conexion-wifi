class CountryDeal {
  const CountryDeal({
    required this.name,
    required this.capital,
    required this.region,
    required this.subregion,
    required this.flagUrl,
    required this.population,
  });

  factory CountryDeal.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as Map<String, dynamic>?;
    final flags = json['flags'] as Map<String, dynamic>?;
    final capitals = json['capital'] as List<dynamic>?;

    return CountryDeal(
      name: name?['common']?.toString() ?? 'Destino sin nombre',
      capital: capitals?.isNotEmpty == true
          ? capitals!.first.toString()
          : 'Capital no disponible',
      region: json['region']?.toString() ?? 'Region',
      subregion: json['subregion']?.toString() ?? 'Zona no especificada',
      flagUrl: flags?['png']?.toString() ?? '',
      population: (json['population'] as num?)?.toInt() ?? 0,
    );
  }

  final String name;
  final String capital;
  final String region;
  final String subregion;
  final String flagUrl;
  final int population;
}
