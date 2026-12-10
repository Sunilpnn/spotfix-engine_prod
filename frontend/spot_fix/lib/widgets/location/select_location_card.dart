import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SelectLocationCard extends StatefulWidget {
  final ValueChanged>? onSendLocation;

  const SelectLocationCard({
    super.key,
    this.onSendLocation,
  });

  @override
  State<SelectLocationCard> createState() =>
      _SelectLocationCardState();
}

class _SelectLocationCardState extends State<SelectLocationCard> {
  final TextEditingController _locationController =
      TextEditingController();

  List<dynamic> _results = [];

  Map<String, dynamic>? _myLocation;

  bool _isLoading = false;
  bool _hasSearched = false;

  static const Color primaryColor = Colors.deepPurple;

  // Search location using OpenStreetMap Nominatim
  Future<void> _searchLocation(String query) async {
    final searchText = query.trim();

    if (searchText.isEmpty) {
      _showMessage('Please enter a location.');
      return;
    }

    if (_isLoading) return;

    setState(() {
      _isLoading = true;
      _results = [];
      _hasSearched = false;
    });

    try {
      // Default search location
      final fixedQuery =
          '$searchText, Palakkad, Kerala, India';

      final uri = Uri.https(
        'nominatim.openstreetmap.org',
        '/search',
        {
          'format': 'jsonv2',
          'q': fixedQuery,
          'countrycodes': 'in',
          'limit': '10',
          'addressdetails': '1',
          'accept-language': 'en',
        },
      );

      debugPrint('========== SELECT LOCATION SEARCH START ==========');
      debugPrint('Location Search URL: $uri');

      final headers = <String, String>{
        'Accept': 'application/json',
      };

      // User-Agent can be specified on native platforms.
      // Browsers control this header on Flutter Web.
      if (!kIsWeb) {
        headers['User-Agent'] =
            'SpotFixFlutterApp/1.0 (com.example.spot_fix)';
      }

      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 20));

      debugPrint('HTTP Status: ${response.statusCode}');
      debugPrint('API Response: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data is! List) {
          throw const FormatException(
            'Invalid location response: expected JSON List',
          );
        }

        if (!mounted) return;

        setState(() {
          _results = data;
          _hasSearched = true;
        });

        if (_results.isEmpty) {
          _showMessage(
            'No locations found. Try another search.',
          );
        }
      } else {
        debugPrint(
          '[SELECT LOCATION HTTP ERROR] Status: ${response.statusCode}, Body: ${response.body}',
        );

        _showMessage(
          'Location search failed. HTTP ${response.statusCode}',
        );
      }
    } on TimeoutException catch (e, stackTrace) {
      debugPrint('[SELECT LOCATION TIMEOUT] $e');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage('Location search timed out.');
    } on FormatException catch (e, stackTrace) {
      debugPrint('[SELECT LOCATION FORMAT ERROR] $e');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage('Invalid location API response.');
    } on http.ClientException catch (e, stackTrace) {
      debugPrint('[SELECT LOCATION NETWORK ERROR] $e');
      debugPrint('URI: ${e.uri}');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Network error while searching location: ${e.message}',
      );
    } catch (e, stackTrace) {
      debugPrint('[SELECT LOCATION UNKNOWN ERROR]');
      debugPrint('Type: ${e.runtimeType}');
      debugPrint('Error: $e');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'Unable to search location. Please try again.',
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }

      debugPrint('========== SELECT LOCATION SEARCH END ==========');
    }
  }

  // Select location
  void _selectLocation(dynamic place) {
    try {
      final latitude = double.parse(
        place['lat'].toString(),
      );

      final longitude = double.parse(
        place['lon'].toString(),
      );

      final locationDTO = <String, dynamic>{
        'addressText': place['display_name'] ?? '',
        'latitude': latitude,
        'longitude': longitude,
        'landmark': '',
        'ward': {
          'id': 1,
        },
      };

      setState(() {
        _myLocation = locationDTO;
        _results = [];
        _hasSearched = false;
        _locationController.clear();
      });

      // Send selected location to parent widget
      widget.onSendLocation?.call(locationDTO);

      _showMessage('Location selected successfully.');
    } catch (e, stackTrace) {
      debugPrint('[LOCATION SELECTION ERROR]');
      debugPrint('Type: ${e.runtimeType}');
      debugPrint('Error: $e');
      debugPrint('Place payload: $place');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage('Unable to select this location.');
    }
  }

  // Show message
  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Header
          const Row(
            children: [
              Icon(
                Icons.location_on,
                color: primaryColor,
              ),

              SizedBox(width: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    'Set the issue location',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Search field
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _locationController,

                  textInputAction: TextInputAction.search,

                  onSubmitted: _searchLocation,

                  decoration: InputDecoration(
                    hintText: 'Search location',

                    prefixIcon: const Icon(
                      Icons.search,
                    ),

                    filled: true,
                    fillColor: Colors.grey.shade50,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: primaryColor,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        _searchLocation(
                          _locationController.text,
                        );
                      },

                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 16,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),

                child: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Search'),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Loading indicator
          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: CircularProgressIndicator(),
              ),
            ),

          // Search results
          if (!_isLoading && _results.isNotEmpty)
            Container(
              constraints: const BoxConstraints(
                maxHeight: 250,
              ),

              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(8),
              ),

              child: ListView.separated(
                shrinkWrap: true,
                itemCount: _results.length,

                separatorBuilder: (context, index) {
                  return Divider(
                    height: 1,
                    color: Colors.grey.shade200,
                  );
                },

                itemBuilder: (context, index) {
                  final place = _results[index];

                  return ListTile(
                    leading: const Icon(
                      Icons.location_on,
                      color: primaryColor,
                    ),

                    title: Text(
                      place['display_name'] ?? '',
                      style: const TextStyle(
                        fontSize: 13,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),

                    trailing: const Icon(
                      Icons.chevron_right,
                    ),

                    onTap: () {
                      _selectLocation(place);
                    },
                  );
                },
              ),
            ),

          // No results
          if (!_isLoading &&
              _hasSearched &&
              _results.isEmpty)
            const Padding(
              padding: EdgeInsets.all(12),
              child: Center(
                child: Text(
                  'No locations found.',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            ),

          // Selected location
          if (_myLocation != null) ...[
            const SizedBox(height: 16),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.deepPurple.shade100,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 18,
                      ),

                      SizedBox(width: 8),

                      Text(
                        'Selected Location',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    _myLocation!['addressText'],
                    style: const TextStyle(
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Latitude: ${_myLocation!['latitude']}',
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),

                  Text(
                    'Longitude: ${_myLocation!['longitude']}',
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _myLocation = null;
                      });
                    },

                    icon: const Icon(
                      Icons.edit_location_alt,
                    ),

                    label: const Text('Change Location'),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}