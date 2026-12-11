import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../services/ticket_search_service.dart';
import '../../services/token_storage.dart';
import '../../widgets/ticket_search/ticket_filter_row.dart';
import '../../widgets/ticket_search/ticket_search_bar.dart';
import '../../widgets/ticket_search/ticket_search_filter.dart';

class TicketSearchPage extends StatefulWidget {
  final TicketSearchService? searchService;

  const TicketSearchPage({
    super.key,
    this.searchService,
  });

  @override
  State<TicketSearchPage> createState() => _TicketSearchPageState();
}

class _TicketSearchPageState extends State<TicketSearchPage> {
  late final TicketSearchService _searchService;
  final TextEditingController _searchController = TextEditingController();
  final TokenStorage _tokenStorage = TokenStorage();

  TicketSearchFilter _filter = const TicketSearchFilter();
  Timer? _debounce;
  bool _isLoading = false;
  String? _errorMessage;
  List<TicketSearchResult> _tickets = const [];

  // Replace these values with exact TicketCategory enum constants from your backend
  final List<String> _ticketTypes = const [
    'ALL',
    'OTHER',
  ];

  Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://localhost:8081',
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

    return dio;
  }

  @override
  void initState() {
    super.initState();
    _searchService = widget.searchService ?? TicketSearchService(dio: _createDio());
    _fetchTickets();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    setState(() {
      _filter = _filter.copyWith(query: value);
    });

    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 350),
      () {
        _fetchTickets();
      },
    );
  }

  Future<void> _fetchTickets() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final items = await _searchService.searchTickets(
        query: _filter.query,
        category: _filter.selectedType,
        createdFromDate: _filter.selectedDate,
      );

      if (!mounted) return;

      setState(() {
        _tickets = items;
        _isLoading = false;
      });
    } on DioException catch (e) {
      if (!mounted) return;

      debugPrint('Ticket search API error: ${e.message}');
      debugPrint('Response: ${e.response?.data}');

      setState(() {
        _errorMessage = e.response?.statusCode == 401
            ? 'Session expired or authentication required. Please log in again.'
            : 'Could not load tickets from API.';
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      debugPrint('Ticket search error: $e');

      setState(() {
        _errorMessage = 'Could not load tickets from API.';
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

  Future<void> _resetAll() async {
    _debounce?.cancel();
    _searchController.clear();
    setState(() {
      _filter = const TicketSearchFilter();
    });
    await _fetchTickets();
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
            const SizedBox(height: 10),
            TicketFilterRow(
              selectedType: _filter.selectedType,
              selectedDate: _filter.selectedDate,
              ticketTypes: _ticketTypes,
              hasActiveFilters: _filter.hasActiveFilters,
              onTypeChanged: _onTypeChanged,
              onPickDate: _pickDate,
              onResetAll: _resetAll,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _buildBodyContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBodyContent() {
    if (_isLoading) {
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

        return Card(
          color: const Color(0xFF1E2630),
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            title: Text(
              '${ticket.author} · Ticket #${ticket.id}',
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
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 6),
                Text(
                  '${ticket.category} · ${ticket.status}$formattedDate',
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