import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../models/travel_package.dart';

const travelCategories = ['Playas', 'Aventura', 'Cultura', 'Parejas'];

const featuredDestinations = [
  Destination(
    id: 'punta-cana',
    city: 'Punta Cana',
    country: 'Republica Dominicana',
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=900&q=80',
    price: 849,
    rating: 4.8,
    days: 5,
    tag: 'Todo incluido',
    category: 'Playas',
  ),
  Destination(
    id: 'cusco',
    city: 'Cusco',
    country: 'Peru',
    imageUrl:
        'https://images.unsplash.com/photo-1526392060635-9d6019884377?auto=format&fit=crop&w=900&q=80',
    price: 420,
    rating: 4.9,
    days: 4,
    tag: 'Historia viva',
    category: 'Cultura',
  ),
  Destination(
    id: 'cartagena',
    city: 'Cartagena',
    country: 'Colombia',
    imageUrl:
        'https://images.unsplash.com/photo-1583531352515-8884af319dc1?auto=format&fit=crop&w=900&q=80',
    price: 690,
    rating: 4.7,
    days: 6,
    tag: 'Caribe urbano',
    category: 'Parejas',
  ),
  Destination(
    id: 'bariloche',
    city: 'Bariloche',
    country: 'Argentina',
    imageUrl:
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=900&q=80',
    price: 760,
    rating: 4.6,
    days: 5,
    tag: 'Lagos y nieve',
    category: 'Aventura',
  ),
];

const readyPackages = [
  TravelPackage(
    title: 'Escapada Romantica',
    subtitle: 'Hotel boutique, traslados y cena frente al mar',
    price: 599,
    icon: Icons.favorite_border,
    accent: Color(0xFFFF6B4A),
  ),
  TravelPackage(
    title: 'Aventura Andina',
    subtitle: 'Tours guiados, tren panoramico y rutas privadas',
    price: 740,
    icon: Icons.terrain,
    accent: Color(0xFF087F8C),
  ),
  TravelPackage(
    title: 'Familia sin Estrés',
    subtitle: 'Vuelos flexibles, hotel con desayuno y asistencia 24/7',
    price: 980,
    icon: Icons.family_restroom,
    accent: Color(0xFF4E6ECA),
  ),
];
