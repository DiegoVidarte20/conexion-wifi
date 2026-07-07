import 'package:flutter/material.dart';

import '../widgets/section_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.savedTrips});

  final int savedTrips;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 98),
        children: [
          const _ProfileHeader(),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Guardados',
                  value: savedTrips.toString(),
                  icon: Icons.bookmark,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: _StatCard(
                  label: 'Viajes',
                  value: '7',
                  icon: Icons.flight_takeoff,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Proximo viaje'),
          const SizedBox(height: 12),
          const _UpcomingTripCard(),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Preferencias'),
          const SizedBox(height: 12),
          const _PreferenceTile(
            icon: Icons.beach_access,
            title: 'Tipo de viaje',
            value: 'Playas y cultura',
          ),
          const _PreferenceTile(
            icon: Icons.hotel,
            title: 'Hospedaje',
            value: '4 estrellas o superior',
          ),
          const _PreferenceTile(
            icon: Icons.payments_outlined,
            title: 'Presupuesto promedio',
            value: '\$700 por persona',
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.support_agent),
            label: const Text('Hablar con asesor'),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF087F8C),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: Color(0xFF087F8C), size: 34),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Raul Viajero',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Cliente Gold · Lima, Peru',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE1E8E8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF087F8C)),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF172121),
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(label, style: const TextStyle(color: Color(0xFF667575))),
        ],
      ),
    );
  }
}

class _UpcomingTripCard extends StatelessWidget {
  const _UpcomingTripCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE1E8E8)),
      ),
      child: const Row(
        children: [
          Icon(Icons.luggage, color: Color(0xFF087F8C), size: 40),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cusco cultural',
                  style: TextStyle(
                    color: Color(0xFF172121),
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '18 Jul · 4 dias · 2 viajeros',
                  style: TextStyle(color: Color(0xFF667575)),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Color(0xFF98A5A5)),
        ],
      ),
    );
  }
}

class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE1E8E8)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF087F8C)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF172121),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(value, style: const TextStyle(color: Color(0xFF667575))),
              ],
            ),
          ),
          const Icon(Icons.edit_outlined, color: Color(0xFF98A5A5)),
        ],
      ),
    );
  }
}
