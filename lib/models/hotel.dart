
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

  // Convert JSON received from FastAPI into a Hotel object
  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: json['id'].toString(),
      name: json['name'],
      location: json['location'],
      rating: (json['rating'] as num).toDouble(),
      pricePerNight: (json['pricePerNight'] as num).toInt(),
      description: json['description'],
      images: List<String>.from(json['images'] ?? []),
      amenities: List<String>.from(json['amenities'] ?? []),
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
