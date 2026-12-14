
import 'package:material_ui/material_ui.dart';

class FilterSection extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;
  final ValueChanged<String> onSortChanged;

  const FilterSection({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filters = ['All Hotels', 'Top Rated', 'Budget'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Explore Hotels',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.sort),
              tooltip: 'Sort hotels',
              onSelected: onSortChanged,
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'Low to High',
                  child: Text('Price: Low to High'),
                ),
                const PopupMenuItem(
                  value: 'High to Low',
                  child: Text('Price: High to Low'),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: filters.map((filter) {
            return ChoiceChip(
              label: Text(filter),
              selected: selectedFilter == filter,
              onSelected: (_) => onFilterChanged(filter),
            );
          }).toList(),
        ),
      ],
    );
  }
}
