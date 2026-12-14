
class Hotel {
  final String id;
  final String name;
  final String location;
  final double rating;
  final int pricePerNight;
  final String description;
  final List<String> images;
  final List<String> amenities;
  bool isFavorite;

  Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.pricePerNight,
    required this.description,
    required this.images,
    required this.amenities,
    this.isFavorite = false,
  });
}
