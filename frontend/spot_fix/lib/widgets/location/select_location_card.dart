
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SelectLocationCard extends StatefulWidget {
  final ValueChanged<Map<String, dynamic>>? onSendLocation;

  const SelectLocationCard({
    super.key,
    this.onSendLocation,
  });

  @override
  State<SelectLocationCard> createState() =>
      _SelectLocationCardState();
}

class _SelectLocationCardState
    extends State<SelectLocationCard> {

  final TextEditingController _locationController =
      TextEditingController();

  List<dynamic> _results = [];

  Map<String, dynamic>? _myLocation;

  bool _isLoading = false;

  // Search location using OpenStreetMap
  Future<void> _searchLocation(String query) async {

    if (query.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _results = [];
    });

    try {
      final fixedQuery =
          '$query, Palakkad, Kerala, India';

      final uri = Uri.https(
        'nominatim.openstreetmap.org',
        '/search',
        {
          'format': 'jsonv2',
          'q': fixedQuery,
          'countrycodes': 'in',
          'limit': '10',
        },
      );

      final response = await http.get(
        uri,
        headers: {
          'User-Agent': 'SpotFixFlutterApp/1.0',
        },
      );

      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        if (!mounted) return;

        setState(() {
          _results = data as List<dynamic>;
        });

      } else {
        _showMessage('Location search failed.');
      }

    } catch (e) {
      _showMessage('Error searching location: $e');

    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // Select location
  void _selectLocation(dynamic place) {

    final locationDTO = {
      'addressText': place['display_name'],
      'latitude': double.parse(place['lat'].toString()),
      'longitude': double.parse(place['lon'].toString()),
      'landmark': '',
      'ward': {
        'id': 1,
      },
    };

    setState(() {
      _myLocation = locationDTO;
      _results = [];
      _locationController.clear();
    });

    widget.onSendLocation?.call(locationDTO);
  }

  // Show message
  void _showMessage(String message) {

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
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

    const primaryColor = Colors.deepPurple;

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
                  ),

                  onSubmitted: _searchLocation,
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
                ),

                child: const Text('Search'),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Loading indicator
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),

          // Search results
          if (_results.isNotEmpty)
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
                      Icons.navigation,
                      color: primaryColor,
                    ),

                    title: Text(
                      place['display_name'] ?? '',
                      style: const TextStyle(
                        fontSize: 13,
                      ),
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
              _results.isEmpty &&
              _locationController.text.isNotEmpty)
            const SizedBox.shrink(),

          // Selected location
          if (_myLocation != null) ...[

            const SizedBox(height: 16),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(8),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Selected Location',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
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
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}