
import 'package:material_ui/material_ui.dart';

import '../models/hotel.dart';

class HotelCard extends StatefulWidget {
  final Hotel hotel;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const HotelCard({
    super.key,
    required this.hotel,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  State<HotelCard> createState() => _HotelCardState();
}

class _HotelCardState extends State<HotelCard> {
  int currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final hotel = widget.hotel;

    return GestureDetector(
      onTap: widget.onTap,
      child: Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 180,
              width: double.infinity,
              child: Stack(
                children: [
                  hotel.images.isEmpty
                      ? Container(
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: Icon(
                              Icons.hotel,
                              size: 60,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : PageView.builder(
                          itemCount: hotel.images.length,
                          onPageChanged: (index) {
                            setState(() {
                              currentImageIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Image.asset(
                              hotel.images[index],
                              width: double.infinity,
                              height: 180,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            );
                          },
                        ),

                  // Favourite button
                  Positioned(
                    top: 12,
                    right: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        onPressed: widget.onFavoriteTap,
                        icon: Icon(
                          hotel.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: hotel.isFavorite
                              ? Colors.red
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Image page indicators
                  if (hotel.images.length > 1)
                    Positioned(
                      bottom: 12,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: List.generate(
                          hotel.images.length,
                          (index) {
                            final isSelected =
                                currentImageIndex == index;

                            return AnimatedContainer(
                              duration: const Duration(
                                milliseconds: 250,
                              ),
                              margin:
                                  const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              width: isSelected ? 20 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white54,
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Hotel information
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 17,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          hotel.location,
                          style: const TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.star,
                        size: 18,
                        color: Colors.orange,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        hotel.rating.toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '₹${hotel.pricePerNight} / night',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
