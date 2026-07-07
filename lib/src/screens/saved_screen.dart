import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../widgets/destination_card.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.destinations,
    required this.onToggleSaved,
  });

  final List<Destination> destinations;
  final ValueChanged<String> onToggleSaved;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 98),
        children: [
          Text(
            'Guardados',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF172121),
              fontWeight: FontWeight.w900,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tus viajes favoritos para comparar y reservar despues.',
            style: TextStyle(color: Color(0xFF667575)),
          ),
          const SizedBox(height: 18),
          if (destinations.isEmpty)
            const _EmptySaved()
          else
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: destinations
                  .map(
                    (destination) => DestinationCard(
                      destination: destination,
                      isSaved: true,
                      onToggleSaved: () => onToggleSaved(destination.id),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _EmptySaved extends StatelessWidget {
  const _EmptySaved();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE1E8E8)),
      ),
      child: const Column(
        children: [
          Icon(Icons.bookmark_add_outlined, size: 44, color: Color(0xFF087F8C)),
          SizedBox(height: 12),
          Text(
            'Aun no guardaste destinos',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          SizedBox(height: 6),
          Text(
            'Toca el icono de guardar en cualquier destino para verlo aqui.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF667575)),
          ),
        ],
      ),
    );
  }
}
