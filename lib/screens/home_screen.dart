import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/hotel.dart';
import '../services/hotel_api_service.dart';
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
  final HotelApiService _hotelApiService = HotelApiService();

  String searchQuery = '';
  String selectedFilter = 'All Hotels';
  String selectedSort = '';
  int selectedBottomIndex = 0;

  List<Hotel> hotels = [];

  bool isLoading = true;
  String? errorMessage;

  Timer? _searchDebounce;
  int _requestId = 0;

  // Keep favourite IDs locally so they survive API refreshes.
  final Set<String> favoriteHotelIds = {};

  @override
  void initState() {
    super.initState();
    fetchHotels();
  }

  // Convert UI filter names into backend filter values.
  String? get apiFilter {
    if (selectedFilter == 'Top Rated') {
      return 'top_rated';
    } else if (selectedFilter == 'Budget') {
      return 'budget';
    }

    return null;
  }

  // Convert UI sorting names into backend sorting values.
  String? get apiSort {
    if (selectedSort == 'Low to High') {
      return 'price_asc';
    } else if (selectedSort == 'High to Low') {
      return 'price_desc';
    }

    return null;
  }

  // Fetch hotel data from FastAPI.
  Future<void> fetchHotels() async {
    final currentRequestId = ++_requestId;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final fetchedHotels = await _hotelApiService.getHotels(
        search: searchQuery,
        filter: apiFilter,
        sortBy: apiSort,
      );

      if (!mounted || currentRequestId != _requestId) {
        return;
      }

      // Restore locally stored favourite states.
      for (final hotel in fetchedHotels) {
        hotel.isFavorite = favoriteHotelIds.contains(hotel.id);
      }

      setState(() {
        hotels = fetchedHotels;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted || currentRequestId != _requestId) {
        return;
      }

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  // Delay search requests slightly to avoid sending a request
  // for every character typed.
  void onSearchChanged(String value) {
    searchQuery = value;

    _searchDebounce?.cancel();

    _searchDebounce = Timer(const Duration(milliseconds: 500), () {
      fetchHotels();
    });
  }

  void toggleFavorite(Hotel hotel) {
    setState(() {
      hotel.isFavorite = !hotel.isFavorite;

      if (hotel.isFavorite) {
        favoriteHotelIds.add(hotel.id);
      } else {
        favoriteHotelIds.remove(hotel.id);
      }
    });
  }

  void openHotelDetails(Hotel hotel) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HotelDetailsScreen(hotel: hotel)),
    );
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show only favourite hotels when Favorites is selected.
    final displayedHotels = selectedBottomIndex == 1
        ? hotels.where((hotel) => hotel.isFavorite).toList()
        : hotels;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Find your perfect stay',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'Discover comfortable hotels for your next trip.',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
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
            // Fixed search and filter area.
            // This remains visible while the hotel list scrolls.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                children: [
                  SearchBarWidget(onSearchChanged: onSearchChanged),
                  const SizedBox(height: 12),
                  FilterSection(
                    selectedFilter: selectedFilter,
                    selectedSort: selectedSort,
                    onFilterChanged: (value) {
                      setState(() {
                        selectedFilter = value;
                      });

                      fetchHotels();
                    },
                    onSortChanged: (value) {
                      setState(() {
                        selectedSort = value;
                      });

                      fetchHotels();
                    },
                  ),
                ],
              ),
            ),

            // Only the hotel list scrolls.
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : errorMessage != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              size: 40,
                              color: Colors.red,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Unable to load hotels.',
                              style: TextStyle(fontSize: 16),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              errorMessage!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: fetchHotels,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : displayedHotels.isEmpty
                  ? const Center(
                      child: Text(
                        'No hotels found.',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ScrollConfiguration(
                      behavior: const MaterialScrollBehavior().copyWith(
                        overscroll: false,
                      ),
                      child: ListView.builder(
                        physics: const ClampingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: displayedHotels.length,
                        itemBuilder: (context, index) {
                          final hotel = displayedHotels[index];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: HotelCard(
                              hotel: hotel,
                              onTap: () => openHotelDetails(hotel),
                              onFavoriteTap: () => toggleFavorite(hotel),
                            ),
                          );
                        },
                      ),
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
