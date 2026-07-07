class Destination {
  const Destination({
    required this.id,
    required this.city,
    required this.country,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.days,
    required this.tag,
    required this.category,
  });

  final String id;
  final String city;
  final String country;
  final String imageUrl;
  final int price;
  final double rating;
  final int days;
  final String tag;
  final String category;
}
