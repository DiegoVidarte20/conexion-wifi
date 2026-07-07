import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/country_deal.dart';

class CountryService {
  CountryService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<CountryDeal>> fetchAmericanCountries() async {
    final uri = Uri.parse(
      'https://restcountries.com/v3.1/region/america'
      '?fields=name,capital,flags,region,subregion,population',
    );

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('No se pudieron cargar destinos internacionales.');
    }

    final decoded = jsonDecode(response.body) as List<dynamic>;
    final countries =
        decoded
            .whereType<Map<String, dynamic>>()
            .map(CountryDeal.fromJson)
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    return countries.take(18).toList();
  }
}
