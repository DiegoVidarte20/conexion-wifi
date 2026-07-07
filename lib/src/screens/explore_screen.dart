import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import '../models/country_deal.dart';
import '../services/country_service.dart';
import '../widgets/destination_card.dart';
import '../widgets/section_header.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.savedDestinationIds,
    required this.onToggleSaved,
  });

  final Set<String> savedDestinationIds;
  final ValueChanged<String> onToggleSaved;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final CountryService _countryService = CountryService();
  final TextEditingController _searchController = TextEditingController();

  late Future<List<CountryDeal>> _countriesFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _countriesFuture = _countryService.fetchAmericanCountries();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _reloadCountries() {
    setState(() {
      _countriesFuture = _countryService.fetchAmericanCountries();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 98),
        children: [
          Text(
            'Explorar',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF172121),
              fontWeight: FontWeight.w900,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Destinos locales y paises reales desde una API gratuita.',
            style: TextStyle(color: Color(0xFF667575)),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value.trim()),
            decoration: InputDecoration(
              hintText: 'Buscar pais, capital o zona',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Destinos recomendados'),
          const SizedBox(height: 12),
          SizedBox(
            height: 292,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final destination = featuredDestinations[index];
                return DestinationCard(
                  destination: destination,
                  isSaved: widget.savedDestinationIds.contains(destination.id),
                  onToggleSaved: () => widget.onToggleSaved(destination.id),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemCount: featuredDestinations.length,
            ),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Paises para cotizar',
            action: 'Recargar',
            onTap: _reloadCountries,
          ),
          const SizedBox(height: 12),
          FutureBuilder<List<CountryDeal>>(
            future: _countriesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const _ApiStateCard(
                  icon: Icons.travel_explore,
                  title: 'Cargando destinos reales',
                  subtitle: 'Consultando Rest Countries...',
                  loading: true,
                );
              }

              if (snapshot.hasError) {
                return _ApiStateCard(
                  icon: Icons.cloud_off,
                  title: 'No se pudo conectar',
                  subtitle:
                      'Revisa internet y toca Recargar para intentar otra vez.',
                  action: _reloadCountries,
                );
              }

              final countries = snapshot.data ?? [];
              final filtered = countries.where((country) {
                final text = [
                  country.name,
                  country.capital,
                  country.region,
                  country.subregion,
                ].join(' ').toLowerCase();
                return text.contains(_query.toLowerCase());
              }).toList();

              if (filtered.isEmpty) {
                return const _ApiStateCard(
                  icon: Icons.search_off,
                  title: 'Sin resultados',
                  subtitle: 'Prueba con otro pais o capital.',
                );
              }

              return Column(
                children: filtered
                    .map(
                      (country) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _CountryTile(country: country),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CountryTile extends StatelessWidget {
  const _CountryTile({required this.country});

  final CountryDeal country;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE1E8E8)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.network(
              country.flagUrl,
              width: 54,
              height: 38,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 54,
                height: 38,
                color: const Color(0xFFE1E8E8),
                child: const Icon(Icons.flag_outlined),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  country.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF172121),
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${country.capital} · ${country.subregion}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF667575)),
                ),
              ],
            ),
          ),
          FilledButton.tonal(onPressed: () {}, child: const Text('Cotizar')),
        ],
      ),
    );
  }
}

class _ApiStateCard extends StatelessWidget {
  const _ApiStateCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.loading = false,
    this.action,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool loading;
  final VoidCallback? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE1E8E8)),
      ),
      child: Row(
        children: [
          loading
              ? const SizedBox(
                  width: 36,
                  height: 36,
                  child: CircularProgressIndicator(strokeWidth: 3),
                )
              : Icon(icon, color: const Color(0xFF087F8C), size: 36),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF172121),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(color: Color(0xFF667575)),
                ),
              ],
            ),
          ),
          if (action != null)
            IconButton(onPressed: action, icon: const Icon(Icons.refresh)),
        ],
      ),
    );
  }
}
