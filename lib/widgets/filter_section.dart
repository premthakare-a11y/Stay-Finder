
import 'package:material_ui/material_ui.dart';

class FilterSection extends StatelessWidget {
  final String selectedFilter;
  final String selectedSort;
  final ValueChanged<String> onFilterChanged;
  final ValueChanged<String> onSortChanged;

  const FilterSection({
    super.key,
    required this.selectedFilter,
    required this.selectedSort,
    required this.onFilterChanged,
    required this.onSortChanged,
  });

  String get selectedOption {
    if (selectedSort == 'Low to High') {
      return 'Price: Low to High';
    }

    if (selectedSort == 'High to Low') {
      return 'Price: High to Low';
    }

    return selectedFilter;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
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
          tooltip: 'Filter and sort hotels',
          onSelected: (value) {
            if (value == 'All Hotels' ||
                value == 'Top Rated' ||
                value == 'Budget') {
              onSortChanged('');
              onFilterChanged(value);
            } else if (value == 'Low to High') {
              onFilterChanged('All Hotels');
              onSortChanged(value);
            } else if (value == 'High to Low') {
              onFilterChanged('All Hotels');
              onSortChanged(value);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'All Hotels',
              child: Text('All Hotels'),
            ),
            const PopupMenuItem(
              value: 'Top Rated',
              child: Text('Top Rated'),
            ),
            const PopupMenuItem(
              value: 'Budget',
              child: Text('Budget'),
            ),
            const PopupMenuDivider(),
            const PopupMenuItem(
              value: 'Low to High',
              child: Text('Price: Low to High'),
            ),
            const PopupMenuItem(
              value: 'High to Low',
              child: Text('Price: High to Low'),
            ),
          ],
          child: Row(
            children: [
              Text(
                selectedOption,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.tune),
            ],
          ),
        ),
      ],
    );
  }
}
