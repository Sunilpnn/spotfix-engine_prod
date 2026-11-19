import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

// Package OpenAPI imports via local package dependency
import 'package:openapi/openapi.dart';

/// Instagram-style Spot Fix ticket feed using OpenAPI generated APIs
/// (`TicketResourceApi` and `AttachmentResourceApi`).
class TicketDashboardPage extends StatefulWidget {
  const TicketDashboardPage({
    super.key,
    required this.baseUrl,
    this.token,
    this.pageSize = 10,
    this.initialToggleValue = true,
    this.onToggleChanged,
  });

  final String baseUrl;
  final String? token;
  final int pageSize;
  final bool initialToggleValue;
  final ValueChanged<bool>? onToggleChanged;

  @override
  State<TicketDashboardPage> createState() => _TicketDashboardPageState();
}

class _TicketDashboardPageState extends State<TicketDashboardPage> {
  late final Openapi _openapi;
  late final TicketResourceApi _ticketApi;
  late final AttachmentResourceApi _attachmentApi;
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _tickets = [];
  int _page = 0;
  bool _isLoading = false;
  bool _hasMore = true;
  String? _error;
  late bool _isTopToggleOn;

  @override
  void initState() {
    super.initState();
    _isTopToggleOn = widget.initialToggleValue;

    _openapi = Openapi(
      dio: Dio(
        BaseOptions(
          baseUrl: widget.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 20),
          headers: {
            'Accept': 'application/json',
            if (widget.token != null && widget.token!.isNotEmpty)
              'Authorization': 'Bearer ${widget.token}',
          },
        ),
      ),
    );

    // Initialize generated OpenAPI API instances from the client package
    _ticketApi = _openapi.getTicketResourceApi();
    _attachmentApi = _openapi.getAttachmentResourceApi();

    _scrollController.addListener(_onScroll);
    _loadTickets();
  }

  void _onScroll() {
    if (!_scrollController.hasClients || _isLoading || !_hasMore) return;

    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 350) {
      _loadTickets();
    }
  }

  Future<void> _loadTickets({bool refresh = false}) async {
    if (_isLoading) return;

    if (refresh) {
      setState(() {
        _page = 0;
        _hasMore = true;
        _error = null;
        _tickets.clear();
      });
    }

    if (!_hasMore) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Fetch paginated tickets using OpenAPI TicketResourceApi
      final response = await _ticketApi.getAllTickets(
        page: _page,
        size: widget.pageSize,
        sort: BuiltList<String>.of(['createdDate,desc']),
      );

      final BuiltList<TicketDTO>? ticketList = response.data;
      final rows = ticketList?.toList() ?? <TicketDTO>[];
      final List<Map<String, dynamic>> loadedTickets = [];

      for (final ticket in rows) {
        final ticketId = ticket.id;
        final List<Map<String, dynamic>> fetchedAttachments = [];

        if (ticketId != null) {
          try {
            // Confirm the exact list method name in attachment_resource_api.dart
            // (e.g., getAllAttachments) and parameter name (ticketIdPeriodEquals).
            final attResponse = await _attachmentApi.getAllAttachments(
              ticketIdPeriodEquals: ticketId,
            );
            final BuiltList<AttachmentDTO>? attList = attResponse.data;
            if (attList != null) {
              for (final att in attList) {
                fetchedAttachments.add({
                  'id': att.id,
                  'filePath': att.filePath,
                  'fileName': att.fileName,
                  'fileType': att.fileType,
                });
              }
            }
          } catch (e) {
            debugPrint('Failed to load attachments for ticket $ticketId: $e');
          }
        }

        final dynamic reporterRef = _extractReporterRef(ticket);

        loadedTickets.add({
          'id': ticket.id,
          'ticketNumber': ticket.id?.toString(),
          'description': ticket.title,
          'status': ticket.status?.name,
          'createdBy': reporterRef?.toString(),
          'attachments': fetchedAttachments,
        });
      }

      if (!mounted) return;

      setState(() {
        _tickets.addAll(loadedTickets);
        _page++;
        _hasMore = rows.length == widget.pageSize;
        _isLoading = false;
      });
    } on DioException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = e.response != null
            ? 'Server error: ${e.response?.statusCode}'
            : 'Could not connect to the server. Check the base URL and network.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Could not load tickets: $e';
      });
    }
  }

  dynamic _extractReporterRef(TicketDTO ticket) {
    final dynamic dynTicket = ticket;
    try {
      return dynTicket.reportedById ??
          dynTicket.reportedBy ??
          dynTicket.createdBy;
    } catch (_) {
      return null;
    }
  }

  String _value(
    Map<String, dynamic> map,
    List<String> keys, {
    String fallback = '',
  }) {
    for (final key in keys) {
      final value = map[key];
      if (value != null && value.toString().trim().isNotEmpty) {
        return value.toString();
      }
    }
    return fallback;
  }

  String _ticketNumber(Map<String, dynamic> ticket) => _value(
        ticket,
        ['ticketNumber', 'id'],
        fallback: 'New ticket',
      );

  String _description(Map<String, dynamic> ticket) => _value(
        ticket,
        ['description', 'title'],
        fallback: 'No description provided.',
      );

  String _status(Map<String, dynamic> ticket) => _value(
        ticket,
        ['status'],
        fallback: 'SUBMITTED',
      );

  String _reporter(Map<String, dynamic> ticket) => _value(
        ticket,
        ['createdBy'],
        fallback: 'Spot Fix user',
      );

  String? _imageUrl(Map<String, dynamic> ticket) {
    final attachments = ticket['attachments'];
    if (attachments is List && attachments.isNotEmpty) {
      final first = attachments.first;
      if (first is Map) {
        final path = _value(
          Map<String, dynamic>.from(first),
          ['filePath', 'fileName'],
        );
        if (path.startsWith('http')) return path;
        if (path.startsWith('/')) return '${widget.baseUrl}$path';
        if (path.isNotEmpty) {
          return '${widget.baseUrl}/api/attachments/file/$path';
        }
      }
    }
    return null;
  }

  Color _statusColor(String status) {
    final value = status.toUpperCase();
    if (value.contains('COMPLETE') || value.contains('RESOLVED')) {
      return const Color(0xFF48C78E);
    }
    if (value.contains('PROGRESS') || value.contains('ASSIGNED')) {
      return const Color(0xFFFFB74D);
    }
    if (value.contains('REJECT')) return const Color(0xFFFF6B6B);
    return const Color(0xFF82B7FF);
  }

  void _handleTopToggle() {
    setState(() {
      _isTopToggleOn = !_isTopToggleOn;
    });
    widget.onToggleChanged?.call(_isTopToggleOn);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101418),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1D242A),
        elevation: 0,
        title: const Text(
          'Spot Fix',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Center(
            child: _SpotFixTopToggle(
              value: _isTopToggleOn,
              onTap: _handleTopToggle,
            ),
          ),
          const SizedBox(width: 14),
        ],
      ),
      body: RefreshIndicator(
        color: const Color(0xFF82B7FF),
        backgroundColor: const Color(0xFF252D34),
        onRefresh: () => _loadTickets(refresh: true),
        child: _buildFeed(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1D242A),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline_rounded, size: 30),
            label: 'Raise',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            label: 'Tickets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildFeed() {
    if (_tickets.isEmpty && _isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_tickets.isEmpty && _error != null) {
      return _messageState(
        icon: Icons.cloud_off_rounded,
        message: _error!,
        buttonText: 'Try again',
        onPressed: () => _loadTickets(),
      );
    }

    if (_tickets.isEmpty) {
      return _messageState(
        icon: Icons.inbox_outlined,
        message: 'No tickets yet. Be the first to report an issue.',
        buttonText: 'Reload',
        onPressed: () => _loadTickets(refresh: true),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
      itemCount: _tickets.length + 1,
      itemBuilder: (context, index) {
        if (index == _tickets.length) {
          if (_error != null) {
            return Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Text(_error!, style: const TextStyle(color: Colors.white70)),
                  TextButton(
                    onPressed: _loadTickets,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          if (_isLoading) {
            return const Padding(
              padding: EdgeInsets.all(22),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          if (!_hasMore) {
            return const Padding(
              padding: EdgeInsets.all(22),
              child: Center(
                child: Text(
                  "You're all caught up",
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            );
          }
          return const SizedBox(height: 24);
        }

        return _ticketCard(_tickets[index]);
      },
    );
  }

  Widget _ticketCard(Map<String, dynamic> ticket) {
    final status = _status(ticket);
    final imageUrl = _imageUrl(ticket);
    final reporter = _reporter(ticket);
    final ticketNo = _ticketNumber(ticket);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF252D34),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xFF46535E),
                  child: Icon(Icons.person, color: Colors.white70),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '@$reporter',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Ticket #$ticketNo',
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz, color: Colors.white70),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: 1.55,
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imagePlaceholder(),
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return _imagePlaceholder(
                        child: const CircularProgressIndicator(),
                      );
                    },
                  ),
                ),
              )
            else
              _imagePlaceholder(),
            const SizedBox(height: 12),
            Text(
              _description(ticket),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _statusChip(status),
                const Spacer(),
                IconButton(
                  tooltip: 'Like',
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border, color: Colors.white70),
                ),
                IconButton(
                  tooltip: 'Comment',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.chat_bubble_outline,
                    color: Colors.white70,
                  ),
                ),
                IconButton(
                  tooltip: 'Location',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.location_on_outlined,
                    color: Color(0xFF9BD3E8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder({Widget? child}) {
    return Container(
      height: 190,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF343E47),
        borderRadius: BorderRadius.circular(14),
      ),
      child: child ??
          const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.image_outlined, color: Colors.white38, size: 38),
              SizedBox(height: 6),
              Text('No ticket image', style: TextStyle(color: Colors.white38)),
            ],
          ),
    );
  }

  Widget _statusChip(String status) {
    final color = _statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(0.13),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.45)),
      ),
      child: Text(
        status.replaceAll('_', ' '),
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _messageState({
    required IconData icon,
    required String message,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 130),
        Icon(icon, color: Colors.white38, size: 54),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: TextButton(onPressed: onPressed, child: Text(buttonText)),
        ),
      ],
    );
  }
}

class _SpotFixTopToggle extends StatelessWidget {
  const _SpotFixTopToggle({
    required this.value,
    required this.onTap,
  });

  final bool value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        width: 58,
        height: 30,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: value ? const Color(0xFF343E47) : const Color(0xFF252D34),
          border: Border.all(
            color: Colors.white.withOpacity(value ? 0.28 : 0.14),
            width: 1,
          ),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: value ? const Color(0xFF566370) : const Color(0xFF3B454F),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: const Icon(
              Icons.settings_outlined,
              size: 14,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}