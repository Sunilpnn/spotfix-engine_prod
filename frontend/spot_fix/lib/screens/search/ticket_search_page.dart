import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:openapi/openapi.dart';

import '../../services/ticket_search_service.dart';
import '../../services/token_storage.dart';
import '../../widgets/ticket_search/ticket_filter_row.dart';
import '../../widgets/ticket_search/ticket_search_bar.dart';
import '../../widgets/ticket_search/ticket_search_filter.dart';
import '../ticket/ticket_detail_page.dart';

class TicketSearchPage extends StatefulWidget {
  final TicketSearchService? searchService;
  final String? baseUrl;

  const TicketSearchPage({
    super.key,
    this.searchService,
    this.baseUrl,
  });

  @override
  State<TicketSearchPage> createState() => _TicketSearchPageState();
}

class _TicketSearchPageState extends State<TicketSearchPage> {
  late final Openapi _openapi;
  late final TicketSearchService _searchService;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _wardController = TextEditingController();
  final TokenStorage _tokenStorage = TokenStorage();

  TicketSearchFilter _filter = const TicketSearchFilter();
  Timer? _debounce;
  bool _isLoading = false;
  bool _isLocating = false;
  String? _errorMessage;
  List<TicketSearchResult> _tickets = const [];

  String _selectedStatus = 'ALL';
  double? _selectedRadiusKm;
  bool _sortByNearest = false;
  double? _userLat;
  double? _userLon;

  final List<String> _ticketTypes = TicketSearchService.allCategories;

  String get _effectiveBaseUrl {
    final custom = widget.baseUrl?.trim();
    if (custom != null && custom.isNotEmpty) {
      return custom;
    }
    return Openapi.basePath;
  }

  String _formatSearchError(Object error, [StackTrace? stackTrace]) {
    if (error is DioException) {
      final uri = error.requestOptions.uri;
      final statusCode = error.response?.statusCode;
      final typeName = error.type.name;
      final underlying = error.error;

      debugPrint(
        '[TicketSearch] DioException uri=$uri status=$statusCode type=$typeName err=$underlying',
      );
      if (stackTrace != null) debugPrint('$stackTrace');

      if (statusCode == 401) {
        return 'Session expired or authentication required. Please log in again.';
      }
      final detail = statusCode != null
          ? 'HTTP $statusCode ($typeName)'
          : '$typeName${underlying != null ? ': $underlying' : ''}';
      return 'Could not load tickets from API ($detail @ $uri).';
    }
    return 'Could not load tickets from API: $error';
  }

  Openapi _createOpenapi() {
    final dio = Dio(
      BaseOptions(
        baseUrl: _effectiveBaseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            final accessToken = await _tokenStorage.readAccessToken();
            if (accessToken != null && accessToken.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $accessToken';
            }
            handler.next(options);
          } catch (e) {
            handler.reject(
              DioException(
                requestOptions: options,
                error: 'Unable to read access token: $e',
              ),
            );
          }
        },
      ),
    );

    return Openapi(dio: dio);
  }

  @override
  void initState() {
    super.initState();
    _openapi = _createOpenapi();
    _searchService =
        widget.searchService ?? TicketSearchService(dio: _openapi.dio);
    _fetchTickets();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _wardController.dispose();
    _openapi.dio.close();
    super.dispose();
  }

  Future<bool> _ensureUserLocation() async {
    if (_userLat != null && _userLon != null) return true;

    setState(() => _isLocating = true);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        if (mounted) {
          setState(() => _errorMessage = 'Please enable GPS / Location services.');
        }
        return false;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted) {
          setState(() => _errorMessage = 'Location permission is required.');
        }
        return false;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      _userLat = pos.latitude;
      _userLon = pos.longitude;
      return true;
    } catch (e) {
      if (mounted) {
        setState(() => _errorMessage = 'Could not get current location: $e');
      }
      return false;
    } finally {
      if (mounted) setState(() => _isLocating = false);
    }
  }

  Future<void> _onRadiusSelected(double? radiusKm) async {
    if (radiusKm == null) {
      setState(() {
        _selectedRadiusKm = null;
        _sortByNearest = false;
      });
      await _fetchTickets();
      return;
    }

    final ok = await _ensureUserLocation();
    if (!ok || !mounted) return;

    setState(() {
      _selectedRadiusKm = radiusKm;
      _sortByNearest = true;
    });
    await _fetchTickets();
  }

  void _onQueryChanged(String value) {
    setState(() {
      _filter = _filter.copyWith(query: value);
    });

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _fetchTickets);
  }

  void _onWardChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _fetchTickets);
  }

  Future<void> _fetchTickets() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final wardText = _wardController.text.trim();
    final parsedWardId = int.tryParse(wardText);

    try {
      final items = await _searchService.searchTickets(
        query: _filter.query,
        category: _filter.selectedType,
        status: _selectedStatus,
        wardId: parsedWardId,
        wardName: parsedWardId == null ? wardText : null,
        createdFromDate: _filter.selectedDate,
        latitude: _selectedRadiusKm != null ? _userLat : null,
        longitude: _selectedRadiusKm != null ? _userLon : null,
        radiusKm: _selectedRadiusKm,
        sortByNearest: _sortByNearest,
      );

      if (!mounted) return;
      setState(() {
        _tickets = items;
        _isLoading = false;
      });
    } catch (e, stackTrace) {
      if (!mounted) return;
      setState(() {
        _errorMessage = _formatSearchError(e, stackTrace);
        _isLoading = false;
      });
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _filter.selectedDate ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _filter = _filter.copyWith(selectedDate: picked);
      });
      await _fetchTickets();
    }
  }

  Future<void> _onTypeChanged(String type) async {
    setState(() {
      _filter = _filter.copyWith(selectedType: type);
    });
    await _fetchTickets();
  }

  Future<void> _onStatusChanged(String status) async {
    setState(() {
      _selectedStatus = status;
    });
    await _fetchTickets();
  }

  Future<void> _resetAll() async {
    _debounce?.cancel();
    _searchController.clear();
    _wardController.clear();
    setState(() {
      _filter = const TicketSearchFilter();
      _selectedStatus = 'ALL';
      _selectedRadiusKm = null;
      _sortByNearest = false;
    });
    await _fetchTickets();
  }

  void _openTicketDetail(TicketSearchResult ticket) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TicketDetailPage(
          ticketId: ticket.id,
          initialTicket: ticket.rawData,
          baseUrl: _effectiveBaseUrl,
          distanceKm: ticket.distanceKm,
        ),
      ),
    );
  }

  Widget _buildRadiusRow() {
    final options = <({String label, double? km})>[
      (label: 'Any km', km: null),
      (label: '1 km', km: 1.0),
      (label: '3 km', km: 3.0),
      (label: '5 km', km: 5.0),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          const Icon(Icons.near_me_outlined, color: Colors.lightBlueAccent, size: 18),
          const SizedBox(width: 6),
          ...options.map((opt) {
            final selected = _selectedRadiusKm == opt.km;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(opt.label),
                selected: selected,
                selectedColor: Colors.lightBlueAccent.withValues(alpha: 0.25),
                backgroundColor: const Color(0xFF1E2630),
                labelStyle: TextStyle(
                  color: selected ? Colors.lightBlueAccent : Colors.white70,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
                onSelected: _isLocating ? null : (_) => _onRadiusSelected(opt.km),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildWardAndStatusRow() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: TextField(
            controller: _wardController,
            onChanged: _onWardChanged,
            style: const TextStyle(color: Colors.white, fontSize: 13.5),
            decoration: InputDecoration(
              isDense: true,
              hintText: 'Ward # or name',
              hintStyle: const TextStyle(color: Colors.white54),
              prefixIcon: const Icon(Icons.location_city, color: Colors.white54, size: 18),
              filled: true,
              fillColor: const Color(0xFF1E2630),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2630),
              borderRadius: BorderRadius.circular(10),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedStatus,
                isExpanded: true,
                dropdownColor: const Color(0xFF1E2630),
                style: const TextStyle(color: Colors.white, fontSize: 13),
                items: TicketSearchService.allStatuses
                    .map(
                      (s) => DropdownMenuItem<String>(
                        value: s,
                        child: Text(s == 'ALL' ? 'All Status' : s.replaceAll('_', ' ')),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) _onStatusChanged(val);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141A21),
      appBar: AppBar(
        backgroundColor: const Color(0xFF141A21),
        title: const Text('Search Tickets'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TicketSearchBar(
              controller: _searchController,
              onChanged: _onQueryChanged,
              onClear: () async {
                _debounce?.cancel();
                _searchController.clear();
                setState(() {
                  _filter = _filter.copyWith(query: '');
                });
                await _fetchTickets();
              },
            ),
            const SizedBox(height: 8),
            _buildWardAndStatusRow(),
            const SizedBox(height: 8),
            _buildRadiusRow(),
            const SizedBox(height: 8),
            TicketFilterRow(
              selectedType: _filter.selectedType,
              selectedDate: _filter.selectedDate,
              ticketTypes: _ticketTypes,
              hasActiveFilters: _filter.hasActiveFilters ||
                  _selectedRadiusKm != null ||
                  _selectedStatus != 'ALL' ||
                  _wardController.text.trim().isNotEmpty,
              onTypeChanged: _onTypeChanged,
              onPickDate: _pickDate,
              onResetAll: _resetAll,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _buildBodyContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBodyContent() {
    if (_isLoading || _isLocating) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.redAccent),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _fetchTickets,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_tickets.isEmpty) {
      return const Center(
        child: Text(
          'No matching tickets found.',
          style: TextStyle(color: Colors.white60),
        ),
      );
    }

    return ListView.builder(
      itemCount: _tickets.length,
      itemBuilder: (context, index) {
        final ticket = _tickets[index];
        final formattedDate = ticket.createdAt == null
            ? ''
            : ' · ${ticket.createdAt!.toLocal().toString().split(' ').first}';
        final distanceLabel = ticket.distanceKm == null
            ? ''
            : ' · ${ticket.distanceKm!.toStringAsFixed(1)} km';
        final wardText =
            ticket.wardLabel.isNotEmpty ? ' · Ward ${ticket.wardLabel}' : '';

        return Card(
          color: const Color(0xFF1E2630),
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            onTap: () => _openTicketDetail(ticket),
            trailing: const Icon(
              Icons.chevron_right,
              color: Colors.white54,
            ),
            title: Text(
              '${ticket.author} · Ticket #${ticket.id}$distanceLabel$wardText',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  ticket.titleOrDescription,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 6),
                Text(
                  '${ticket.category.replaceAll('_', ' ')} · ${ticket.status}$formattedDate',
                  style: const TextStyle(
                    color: Colors.lightBlueAccent,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}