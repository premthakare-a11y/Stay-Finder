
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/hotel.dart';

class HotelApiService {
  // Defaults to the Android emulator host alias; override with --dart-define=API_BASE_URL=... for iOS/cloud builds.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );

  // Fetch all hotels, with optional search, filter and sorting.
  Future<List<Hotel>> getHotels({
    String? search,
    String? filter,
    String? sortBy,
  }) async {
    try {
      final queryParameters = <String, String>{};

      if (search != null && search.trim().isNotEmpty) {
        queryParameters['search'] = search.trim();
      }

      if (filter != null && filter.isNotEmpty) {
        queryParameters['filter'] = filter;
      }

      if (sortBy != null && sortBy.isNotEmpty) {
        queryParameters['sort_by'] = sortBy;
      }

      final uri = Uri.parse('$baseUrl/hotels/').replace(
        queryParameters: queryParameters,
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);

        return jsonData
            .map((hotel) => Hotel.fromJson(hotel))
            .toList();
      } else {
        throw Exception(
          'Failed to load hotels: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching hotels: $e');
    }
  }

  // Fetch one hotel using its ID.
  Future<Hotel> getHotelById(String hotelId) async {
    try {
      final uri = Uri.parse('$baseUrl/hotels/$hotelId');

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        return Hotel.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        throw Exception('Hotel not found');
      } else {
        throw Exception(
          'Failed to load hotel: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching hotel details: $e');
    }
  }
}
