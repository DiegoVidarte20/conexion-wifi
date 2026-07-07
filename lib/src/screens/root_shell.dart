import 'package:flutter/material.dart';

import '../data/travel_data.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'saved_screen.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _selectedIndex = 0;
  final Set<String> _savedDestinationIds = {'cusco'};

  void _toggleSaved(String id) {
    setState(() {
      if (_savedDestinationIds.contains(id)) {
        _savedDestinationIds.remove(id);
      } else {
        _savedDestinationIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final savedDestinations = featuredDestinations
        .where((destination) => _savedDestinationIds.contains(destination.id))
        .toList();

    final screens = [
      HomeScreen(
        savedDestinationIds: _savedDestinationIds,
        onToggleSaved: _toggleSaved,
      ),
      ExploreScreen(
        savedDestinationIds: _savedDestinationIds,
        onToggleSaved: _toggleSaved,
      ),
      SavedScreen(destinations: savedDestinations, onToggleSaved: _toggleSaved),
      ProfileScreen(savedTrips: savedDestinations.length),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explorar',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Guardados',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
