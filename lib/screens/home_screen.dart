
import 'package:material_ui/material_ui.dart';

import '../data/hotel_data.dart';
import '../models/hotel.dart';
import '../widgets/filter_section.dart';
import '../widgets/hotel_card.dart';
import '../widgets/search_bar_widget.dart';
import 'hotel_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';
  String selectedFilter = 'All Hotels';
  String selectedSort = '';
  int selectedBottomIndex = 0;

  List<Hotel> get filteredHotels {
    List<Hotel> hotels = hotelList.where((hotel) {
      final matchesSearch =
          hotel.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          hotel.location.toLowerCase().contains(searchQuery.toLowerCase());

      bool matchesFilter = true;

      if (selectedFilter == 'Top Rated') {
        matchesFilter = hotel.rating >= 4.7;
      } else if (selectedFilter == 'Budget') {
        matchesFilter = hotel.pricePerNight <= 4000;
      }

      final matchesFavorite =
          selectedBottomIndex != 1 || hotel.isFavorite;

      return matchesSearch && matchesFilter && matchesFavorite;
    }).toList();

    if (selectedSort == 'Low to High') {
      hotels.sort(
        (a, b) => a.pricePerNight.compareTo(b.pricePerNight),
      );
    } else if (selectedSort == 'High to Low') {
      hotels.sort(
        (a, b) => b.pricePerNight.compareTo(a.pricePerNight),
      );
    }

    return hotels;
  }

  void toggleFavorite(Hotel hotel) {
    setState(() {
      hotel.isFavorite = !hotel.isFavorite;
    });
  }

  void openHotelDetails(Hotel hotel) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HotelDetailsScreen(hotel: hotel),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hotels = filteredHotels;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'StayFinder',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Find your perfect stay',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Discover comfortable hotels for your next trip.',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 18),
                  SearchBarWidget(
                    onSearchChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  FilterSection(
                    selectedFilter: selectedFilter,
                    onFilterChanged: (value) {
                      setState(() {
                        selectedFilter = value;
                      });
                    },
                    onSortChanged: (value) {
                      setState(() {
                        selectedSort = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: hotels.isEmpty
                  ? const Center(
                      child: Text(
                        'No hotels found.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      itemCount: hotels.length,
                      itemBuilder: (context, index) {
                        final hotel = hotels[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: HotelCard(
                            hotel: hotel,
                            onTap: () => openHotelDetails(hotel),
                            onFavoriteTap: () =>
                                toggleFavorite(hotel),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedBottomIndex,
        onTap: (index) {
          setState(() {
            selectedBottomIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
