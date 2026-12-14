
import 'package:material_ui/material_ui.dart';

class AmenitiesGrid extends StatelessWidget {
  final List<String> amenities;

  const AmenitiesGrid({
    super.key,
    required this.amenities,
  });

  IconData getAmenityIcon(String amenity) {
    switch (amenity.toLowerCase()) {
      case 'free wi-fi':
        return Icons.wifi;
      case 'swimming pool':
        return Icons.pool;
      case 'restaurant':
        return Icons.restaurant;
      case 'parking':
        return Icons.local_parking;
      case 'air conditioning':
        return Icons.ac_unit;
      case 'room service':
        return Icons.room_service;
      case 'spa':
        return Icons.spa;
      case 'beach access':
        return Icons.beach_access;
      case 'bar':
        return Icons.local_bar;
      default:
        return Icons.check_circle_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: amenities.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 3.5,
      ),
      itemBuilder: (context, index) {
        final amenity = amenities[index];

        return Row(
          children: [
            Icon(
              getAmenityIcon(amenity),
              color: Theme.of(context).colorScheme.primary,
              size: 21,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                amenity,
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ],
        );
      },
    );
  }
}
