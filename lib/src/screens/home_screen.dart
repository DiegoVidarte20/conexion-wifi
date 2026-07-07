import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import '../widgets/destination_card.dart';
import '../widgets/package_tile.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.savedDestinationIds,
    required this.onToggleSaved,
  });

  final Set<String> savedDestinationIds;
  final ValueChanged<String> onToggleSaved;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Playas';

  @override
  Widget build(BuildContext context) {
    final filteredDestinations = featuredDestinations
        .where((destination) => destination.category == _selectedCategory)
        .toList();
    final visibleDestinations = filteredDestinations.isEmpty
        ? featuredDestinations
        : filteredDestinations;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Header(),
                  const SizedBox(height: 18),
                  const _HeroOffer(),
                  const SizedBox(height: 18),
                  const _SearchPanel(),
                  const SizedBox(height: 22),
                  const SectionHeader(
                    title: 'Explora destinos',
                    action: 'Ver todo',
                  ),
                  const SizedBox(height: 12),
                  _CategorySelector(
                    selectedCategory: _selectedCategory,
                    onSelected: (category) {
                      setState(() => _selectedCategory = category);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 292,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final destination = visibleDestinations[index];
                  return DestinationCard(
                    destination: destination,
                    isSaved: widget.savedDestinationIds.contains(
                      destination.id,
                    ),
                    onToggleSaved: () => widget.onToggleSaved(destination.id),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemCount: visibleDestinations.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: SectionHeader(
                title: 'Paquetes listos',
                action: 'Personalizar',
              ),
            ),
          ),
          SliverList.separated(
            itemCount: readyPackages.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: PackageTile(package: readyPackages[index]),
              );
            },
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 98)),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Viaja Facil',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF172121),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Tu proxima ruta empieza aqui',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF5F6F70),
                ),
              ),
            ],
          ),
        ),
        IconButton.filledTonal(
          onPressed: () {},
          tooltip: 'Notificaciones',
          icon: const Icon(Icons.notifications_none),
        ),
      ],
    );
  }
}

class _HeroOffer extends StatelessWidget {
  const _HeroOffer();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 184,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1100&q=80',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: const Color(0xFF087F8C)),
            ),
            Container(color: Colors.black.withValues(alpha: 0.28)),
            const Padding(
              padding: EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _OfferTag(),
                  SizedBox(height: 10),
                  Text(
                    'Caribe desde \$599',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Vuelos, hotel y asistencia incluidos',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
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

class _OfferTag extends StatelessWidget {
  const _OfferTag();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(
          'Oferta de temporada',
          style: TextStyle(
            color: Color(0xFFB64228),
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _SearchPanel extends StatelessWidget {
  const _SearchPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Buscar destino',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                tooltip: 'Filtros',
                onPressed: () {},
                icon: const Icon(Icons.tune),
              ),
              filled: true,
              fillColor: const Color(0xFFF1F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _TripInfo(
                  icon: Icons.calendar_month,
                  label: 'Salida',
                  value: 'Jul 18',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _TripInfo(
                  icon: Icons.group_outlined,
                  label: 'Viajeros',
                  value: '2 adultos',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TripInfo extends StatelessWidget {
  const _TripInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFA),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE1E8E8)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF087F8C), size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF6C7979),
                    fontSize: 12,
                  ),
                ),
                Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF172121),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategorySelector extends StatelessWidget {
  const _CategorySelector({
    required this.selectedCategory,
    required this.onSelected,
  });

  final String selectedCategory;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: travelCategories.map((category) {
          final selected = category == selectedCategory;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(category),
              selected: selected,
              selectedColor: const Color(0xFF087F8C),
              labelStyle: TextStyle(
                color: selected ? Colors.white : const Color(0xFF324242),
                fontWeight: FontWeight.w700,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              onSelected: (_) => onSelected(category),
            ),
          );
        }).toList(),
      ),
    );
  }
}
