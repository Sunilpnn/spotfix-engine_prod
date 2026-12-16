import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import 'ticket_dashboard_styles.dart';
import '../../widgets/ticket_raise/ticket_page.dart';
import '../../screens/my_tickets/user_tickets_page.dart';

import '../../screens/search/ticket_search_page.dart';
import '../profile/user_profile_page.dart';
import '../../services/token_storage.dart';

class TicketDashboardPage extends StatefulWidget {
  const TicketDashboardPage({
    super.key,
    this.baseUrl,
    this.token,
    this.currentUserId,
    this.pageSize = 10,
    this.initialToggleValue = true,
    this.onToggleChanged,
  });

  final String? baseUrl;
  final String? token;
  final int? currentUserId;
  final int pageSize;
  final bool initialToggleValue;
  final ValueChanged<bool>? onToggleChanged;

  @override
  State<TicketDashboardPage> createState() =>
      _TicketDashboardPageState();
}

class _TicketDashboardPageState
    extends State<TicketDashboardPage> {
  late final Openapi _openapi;

  final ScrollController _scrollController =
      ScrollController();

  final List<Map<String, dynamic>> _tickets = [];

  int _page = 0;

  bool _isLoading = false;
  bool _hasMore = true;
  bool _isTopToggleOn = true;

  String? _error;

  String? _token;
  int? _userId;


//open api base url connection 

String get _baseUrl {
  final value = widget.baseUrl?.trim();

  if (value != null && value.isNotEmpty) {
    return value;
  }

  return Openapi.basePath;
}


  Map<String, String> get _imageHeaders {
    final token = _token?.trim();

    if (token == null || token.isEmpty) {
      return {};
    }

    return {
      'Authorization': 'Bearer $token',
    };
  }

  @override
  void initState() {
    super.initState();

    _isTopToggleOn = widget.initialToggleValue;
    _userId = widget.currentUserId;
    _token = widget.token?.trim();

    final dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    // Adds the token to every request, even if it is loaded after Dio is created.
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final t = _token;
          if (t != null && t.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $t';
          }
          handler.next(options);
        },
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        responseHeader: false,
        responseBody: false,
        error: true,
      ),
    );

    _openapi = Openapi(dio: dio);

    _scrollController.addListener(_onScroll);

    _init();
  }

  // Loads the stored token (if none was passed in) and then the first page.
  Future<void> _init() async {
    if (_token == null || _token!.isEmpty) {
      try {
        final stored = await TokenStorage().readAccessToken();
        if (stored != null && stored.isNotEmpty) {
          _token = stored;
        }
      } catch (e) {
        debugPrint('Token read failed: $e');
      }
    }

    _userId ??= _userIdFromJwt(_token);

    if (!mounted) return;

    setState(() {});
    _loadTickets();
  }

  /// Reads the user id from the JWT payload.
  /// Adjust the claim names below to match your token.
  int? _userIdFromJwt(String? jwt) {
    if (jwt == null || jwt.isEmpty) return null;

    try {
      final parts = jwt.split('.');
      if (parts.length != 3) return null;

      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      ) as Map<String, dynamic>;

      for (final key in ['userId', 'user_id', 'id', 'uid']) {
        final v = payload[key];
        if (v is num) return v.toInt();
        if (v is String && int.tryParse(v) != null) return int.parse(v);
      }
    } catch (_) {}

    return null;
  }

  // ==========================================
  // PAGINATION
  // ==========================================

  void _onScroll() {
    if (!_scrollController.hasClients ||
        _isLoading ||
        !_hasMore) {
      return;
    }

    final position = _scrollController.position;

    if (position.pixels >=
        position.maxScrollExtent - 350) {
      _loadTickets();
    }
  }

  // ==========================================
  // FETCH ATTACHMENTS
  // ==========================================

  Future<List<Map<String, dynamic>>> _loadAttachments(
    dynamic ticketId,
  ) async {
    if (ticketId == null) return [];

    final parsedTicketId =
        int.tryParse(ticketId.toString());

    if (parsedTicketId == null) {
      debugPrint('Invalid ticket ID: $ticketId');
      return [];
    }

    try {
      debugPrint(
        'Fetching attachments for ticket $parsedTicketId',
      );

      final response =
          await _openapi.dio.get<List<dynamic>>(
        '/api/attachments',
        queryParameters: {
          'ticketId.equals': parsedTicketId,
          'page': 0,
          'size': 20,
        },
      );

      final rows = response.data ?? [];

      final attachments = <Map<String, dynamic>>[];

      for (final row in rows) {
        if (row is! Map) continue;

        final attachment =
            Map<String, dynamic>.from(row);

        attachments.add(attachment);

        debugPrint(
          'Attachment found: '
          '${attachment['fileName']} '
          '| ID: ${attachment['id']}',
        );
      }

      debugPrint(
        'Ticket $parsedTicketId: '
        '${attachments.length} attachments',
      );

      return attachments;
    } on DioException catch (error) {
      debugPrint(
        'Attachment API error: ${error.message}',
      );

      debugPrint(
        'Status: ${error.response?.statusCode}',
      );

      return [];
    } catch (error, stackTrace) {
      debugPrint('Attachment error: $error');
      debugPrint('$stackTrace');

      return [];
    }
  }

  // ==========================================
  // FETCH ATTACHMENTS FOR EACH TICKET
  // ==========================================

  Future<void> _fetchAttachmentsForTicket(
    Map<String, dynamic> ticket,
  ) async {
    final ticketId = ticket['id'];

    final attachments =
        await _loadAttachments(ticketId);

    if (!mounted) return;

    final index = _tickets.indexWhere(
      (item) => item['id'] == ticketId,
    );

    if (index == -1) return;

    setState(() {
      _tickets[index]['attachments'] = attachments;
      _tickets[index]['attachmentsLoading'] = false;
    });

    debugPrint(
      'Ticket $ticketId attachment fetching completed: '
      '${attachments.length}',
    );
  }

  // ==========================================
  // LOAD TICKETS 
  // ==========================================

  Future<void> _loadTickets({
    bool refresh = false,
  }) async {
    if (_isLoading) return;

    if (refresh) {
      _page = 0;
      _hasMore = true;
      _error = null;
      _tickets.clear();
    }

    if (!_hasMore) {
      if (mounted) setState(() {});
      return;
    }

    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      debugPrint('Loading tickets from $_baseUrl');

      final response =
          await _openapi.dio.get<List<dynamic>>(
        '/api/tickets',
        queryParameters: {
          'page': _page,
          'size': widget.pageSize,
          'sort': 'createdDate,desc',
        },
      );

      final rows = response.data ?? [];

      final loadedTickets =
          <Map<String, dynamic>>[];

      for (final item in rows) {
        if (item is! Map) continue;

        final ticketMap =
            Map<String, dynamic>.from(item);

        final ticketId = ticketMap['id'];

        final reporterValue =
            ticketMap['reportedBy'];

        final Map<String, dynamic>? reporterMap =
            reporterValue is Map
                ? Map<String, dynamic>.from(
                    reporterValue,
                  )
                : null;

        loadedTickets.add({
          ...ticketMap,
          'id': ticketId,
          'ticketNumber': ticketId?.toString(),
          'description':
              ticketMap['title'] ??
              ticketMap['description'] ??
              'No description provided.',
          'status':
              ticketMap['status']?.toString() ??
              'SUBMITTED',
          'createdBy':
              reporterMap?['login']?.toString() ??
              ticketMap['createdBy']?.toString(),
          'attachments': <Map<String, dynamic>>[],
          'attachmentsLoading': true,
        });
      }

      if (!mounted) return;

      setState(() {
        _tickets.addAll(loadedTickets);
        _page++;
        _hasMore = rows.length == widget.pageSize;
        _isLoading = false;
      });

      // Fetch attachments independently.
      for (final ticket in loadedTickets) {
        _fetchAttachmentsForTicket(ticket);
      }
    } on DioException catch (error) {
      if (!mounted) return;

      debugPrint('Ticket API error: ${error.message}');

      debugPrint(
        'Status: ${error.response?.statusCode}',
      );

      setState(() {
        _isLoading = false;
        _error =
            'Could not load tickets. Check your server connection.  ${error.message}  ${error.response?.statusCode} ' ;
      });
    } catch (error, stackTrace) {
      if (!mounted) return;

      debugPrint('Unexpected ticket error: $error');
      debugPrint('$stackTrace');

      setState(() {
        _isLoading = false;
        _error = 'Unexpected error: $error';
      });
    }
  }

  // ==========================================
  // COMMON HELPERS
  // ==========================================

  String _value(
    Map<String, dynamic> map,
    List<String> keys, {
    String fallback = '',
  }) {
    for (final key in keys) {
      final value = map[key];

      if (value != null &&
          value.toString().trim().isNotEmpty) {
        return value.toString();
      }
    }

    return fallback;
  }

  String _ticketNumber(
    Map<String, dynamic> ticket,
  ) {
    return _value(
      ticket,
      ['ticketNumber', 'id'],
      fallback: 'New ticket',
    );
  }

  String _description(
    Map<String, dynamic> ticket,
  ) {
    return _value(
      ticket,
      ['description', 'title'],
      fallback: 'No description provided.',
    );
  }

  String _status(
    Map<String, dynamic> ticket,
  ) {
    return _value(
      ticket,
      ['status'],
      fallback: 'SUBMITTED',
    );
  }

  String _reporter(
    Map<String, dynamic> ticket,
  ) {
    return _value(
      ticket,
      ['createdBy'],
      fallback: 'Spot Fix user',
    );
  }

  // ==========================================
  // IMAGE DATA
  // ==========================================

  Uint8List? _getImageBytes(
    Map<String, dynamic> attachment,
  ) {
    final rawValue =
        attachment['file'] ??
        attachment['fileData'] ??
        attachment['content'];

    if (rawValue == null) return null;

    if (rawValue is Uint8List) {
      return rawValue;
    }

    if (rawValue is List<int>) {
      return Uint8List.fromList(rawValue);
    }

    var encoded = rawValue.toString().trim();

    if (encoded.isEmpty) return null;

    if (encoded.startsWith('data:')) {
      final commaIndex = encoded.indexOf(',');

      if (commaIndex != -1) {
        encoded = encoded.substring(commaIndex + 1);
      }
    }

    encoded = encoded.replaceAll(
      RegExp(r'\s+'),
      '',
    );

    try {
      final bytes = base64Decode(
        base64.normalize(encoded),
      );

      if (bytes.isNotEmpty) {
        return Uint8List.fromList(bytes);
      }
    } catch (error) {
      debugPrint(
        'Image Base64 decoding failed: $error',
      );
    }

    return null;
  }

  // ==========================================
  // IMAGE URL
  // ==========================================

  String? _getImageUrl(
    Map<String, dynamic> attachment,
  ) {
    final path = _value(
      attachment,
      [
        'downloadUrl',
        'url',
        'imageUrl',
        'filePath',
        'path',
      ],
    );

    if (path.isEmpty) return null;

    final normalizedPath =
        path.replaceAll('\\', '/');

    final uri = Uri.tryParse(normalizedPath);

    if (uri != null &&
        (uri.scheme == 'http' ||
         uri.scheme == 'https')) {
      return uri.toString();
    }

    final baseUri = Uri.parse(_baseUrl);

    final absolutePath =
        normalizedPath.startsWith('/')
            ? normalizedPath
            : '/$normalizedPath';

    final encodedPath = absolutePath
        .split('/')
        .map(Uri.encodeComponent)
        .join('/');

    return baseUri.resolve(encodedPath).toString();
  }

  // ==========================================
  // IMAGE WIDGET
  // ==========================================

  Widget _buildAttachmentImage(
    Map<String, dynamic> attachment, {
    required BoxFit fit,
  }) {
    final bytes = _getImageBytes(attachment);

    if (bytes != null && bytes.isNotEmpty) {
      return Image.memory(
        bytes,
        fit: fit,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('Image display error: $error');

          return _brokenImage();
        },
      );
    }

    final url = _getImageUrl(attachment);   

    if (url == null) {
      return _brokenImage();
    }

    return Image.network(
      url,
      headers: _imageHeaders,
      fit: fit,
      width: double.infinity,
      loadingBuilder: (
        context,
        child,
        progress,
      ) {
        if (progress == null) return child;

        return const Center(
          child: CircularProgressIndicator(),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        debugPrint('Image URL: $url');
        debugPrint('Image network error: $error');

        return _brokenImage();
      },
    );
  }

  Widget _brokenImage() {
    return Container(
      color: TicketDashboardStyles.imageBackground,
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image_outlined,
        color: Colors.white38,
        size: 40,
      ),
    );
  }

  // ==========================================
  // FULLSCREEN IMAGE VIEWER
  // ==========================================

  void _openImageViewer(
    List<Map<String, dynamic>> attachments,
    int initialIndex,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _AttachmentViewerPage(
          attachments: attachments,
          initialIndex: initialIndex,
          baseUrl: _baseUrl,
          headers: _imageHeaders,
        ),
      ),
    );
  }

  // ==========================================
  // TICKET IMAGE GALLERY
  // ==========================================

  Widget _buildTicketGallery(
    List<Map<String, dynamic>> attachments,
  ) {
    if (attachments.isEmpty) {
      return const SizedBox.shrink();
    }

    if (attachments.length == 1) {
      return GestureDetector(
        onTap: () => _openImageViewer(
          attachments,
          0,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            TicketDashboardStyles.imageRadius,
          ),
          child: AspectRatio(
            aspectRatio: 1.55,
            child: _buildAttachmentImage(
              attachments[0],
              fit: BoxFit.cover,
            ),
          ),
        ),
      );
    }

    return _TicketImageCarousel(
      attachments: attachments,
      onImageTap: (index) {
        _openImageViewer(
          attachments,
          index,
        );
      },
      imageBuilder: (attachment) {
        return _buildAttachmentImage(
          attachment,
          fit: BoxFit.cover,
        );
      },
    );
  }

  // ==========================================
  // STATUS CHIP
  // ==========================================

  Widget _statusChip(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 7,
      ),
      decoration:
          TicketDashboardStyles.statusDecoration(status),
      child: Text(
        status.replaceAll('_', ' '),
        style:
            TicketDashboardStyles.statusTextStyle(status),
      ),
    );
  }

  // ==========================================
  // TOP TOGGLE
  // ==========================================

  void _handleTopToggle() {
    setState(() {
      _isTopToggleOn = !_isTopToggleOn;
    });

    widget.onToggleChanged?.call(
      _isTopToggleOn,
    );
  }

  // ==========================================
  // TICKET CARD
  // ==========================================

  Widget _ticketCard(
    Map<String, dynamic> ticket,
  ) {
    final status = _status(ticket);
    final reporter = _reporter(ticket);
    final ticketNo = _ticketNumber(ticket);

    final attachments =
        (ticket['attachments'] as List?)
                ?.whereType<Map>()
                .map(
                  (item) =>
                      Map<String, dynamic>.from(item),
                )
                .toList() ??
            <Map<String, dynamic>>[];

    final isAttachmentLoading =
        ticket['attachmentsLoading'] == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: TicketDashboardStyles.cardDecoration(),
      child: Padding(
        padding: const EdgeInsets.all(
          TicketDashboardStyles.cardPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // USER INFORMATION

            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor:
                      TicketDashboardStyles.avatarBackground,
                  child: Icon(
                    Icons.person,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        '@$reporter',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            TicketDashboardStyles.username,
                      ),

                      const SizedBox(height: 3),

                      Text(
                        'Ticket #$ticketNo',
                        style:
                            TicketDashboardStyles.ticketNumber,
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_horiz,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // ATTACHMENT LOADING OR GALLERY

            if (isAttachmentLoading)
              Container(
                height: 190,
                width: double.infinity,
                decoration:
                    TicketDashboardStyles.imageDecoration(),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              )
            else if (attachments.isNotEmpty)
              _buildTicketGallery(attachments),

            // No image section when there are no attachments.

            const SizedBox(height: 12),

            // DESCRIPTION

            Text(
              _description(ticket),
              style: TicketDashboardStyles.description,
            ),

            const SizedBox(height: 12),

            // ACTIONS

            Row(
              children: [
                _statusChip(status),

                const Spacer(),

                IconButton(
                  tooltip: 'Like',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.favorite_border,
                    color: Colors.white70,
                  ),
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

  // ==========================================
  // FEED
  // ==========================================

  Widget _buildFeed() {
    if (_tickets.isEmpty && _isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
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
        message:
            'No tickets yet. Be the first to report an issue.',
        buttonText: 'Reload',
        onPressed: () =>
            _loadTickets(refresh: true),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        TicketDashboardStyles.pagePadding,
        TicketDashboardStyles.pagePadding,
        TicketDashboardStyles.pagePadding,
        24,
      ),
      itemCount: _tickets.length + 1,
      itemBuilder: (context, index) {
        if (index == _tickets.length) {
          if (_error != null) {
            return Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Text(
                    _error!,
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  TextButton(
                    onPressed: () => _loadTickets(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (_isLoading) {
            return const Padding(
              padding: EdgeInsets.all(22),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (!_hasMore) {
            return const Padding(
              padding: EdgeInsets.all(22),
              child: Center(
                child: Text(
                  "You're all caught up",
                  style: TextStyle(
                    color: Colors.white54,
                  ),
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

  // ==========================================
  // EMPTY / ERROR STATE
  // ==========================================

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

        Icon(
          icon,
          color: Colors.white38,
          size: 54,
        ),

        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
          ),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ),

        const SizedBox(height: 16),

        Center(
          child: TextButton(
            onPressed: onPressed,
            child: Text(buttonText),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // DISPOSE
  // ==========================================

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _openapi.dio.close();

    super.dispose();
  }

  // ==========================================
  // MAIN BUILD
  // ==========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TicketDashboardStyles.background,

      appBar: AppBar(
        backgroundColor: TicketDashboardStyles.appBar,
        elevation: 0,

        title: const Text(
          'Spot Fix',
          style: TicketDashboardStyles.appTitle,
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

        color: TicketDashboardStyles.primary,

        backgroundColor: TicketDashboardStyles.card,
         
        onRefresh: () =>
            _loadTickets(refresh: true),
        child: _buildFeed(),
      ),




      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: TicketDashboardStyles.appBar,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,

        // screen and widgets navigations

      onTap: (index) {
  if (index == 1) {
    // Search Tickets
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TicketSearchPage(),
      ),
    );
  }  else if (index == 2) {
    // Raise Ticket
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TicketPage(
          baseUrl: _baseUrl,
          token: _token,
          currentUserId: _userId ?? 0,
        ),
      ),
    );
  }  else if (index == 3) {
  // My Tickets
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => UserTicketsPage(
        baseUrl: _baseUrl,
        token: _token,
        userId: _userId,
      ),
    ),
  );
}
  else if (index == 4) {
    // Profile
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const UserProfilePage(),
      ),
    );
  }

      },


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
            icon: Icon(
              Icons.add_circle_outline_rounded,
              size: 30,
            ),
            label: 'Raise',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.confirmation_number_outlined,
            ),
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
}

// ==============================================
// IMAGE CAROUSEL
// ==============================================

class _TicketImageCarousel extends StatefulWidget {
  const _TicketImageCarousel({
    required this.attachments,
    required this.onImageTap,
    required this.imageBuilder,
  });

  final List<Map<String, dynamic>> attachments;
  final ValueChanged<int> onImageTap;

  final Widget Function(
    Map<String, dynamic> attachment,
  ) imageBuilder;

  @override
  State<_TicketImageCarousel> createState() =>
      _TicketImageCarouselState();
}

class _TicketImageCarouselState
    extends State<_TicketImageCarousel> {
  late final PageController _pageController;

  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(
            TicketDashboardStyles.imageRadius,
          ),
          child: SizedBox(
            height: 220,
            width: double.infinity,
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: widget.attachments.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        widget.onImageTap(index);
                      },
                      child: widget.imageBuilder(
                        widget.attachments[index],
                      ),
                    );
                  },
                ),

                // VIEW BUTTON

                Positioned(
                  right: 10,
                  top: 10,
                  child: Material(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        widget.onImageTap(_currentIndex);
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.open_in_full,
                              color: Colors.white,
                              size: 15,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'View',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // IMAGE COUNTER

                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 6,
                    ),
                    decoration:
                        TicketDashboardStyles.imageCounterDecoration(),
                    child: Text(
                      '${_currentIndex + 1} / ${widget.attachments.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 9),

        // PAGE INDICATORS

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.attachments.length,
            (index) {
              final isSelected =
                  index == _currentIndex;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(
                  horizontal: 3,
                ),
                width: isSelected ? 18 : 7,
                height: 7,
                decoration:
                    TicketDashboardStyles.pageIndicator(
                  selected: isSelected,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ==============================================
// FULLSCREEN ATTACHMENT VIEWER
// ==============================================

class _AttachmentViewerPage extends StatefulWidget {
  const _AttachmentViewerPage({
    required this.attachments,
    required this.initialIndex,
    required this.baseUrl,
    required this.headers,
  });

  final List<Map<String, dynamic>> attachments;
  final int initialIndex;
  final String baseUrl;
  final Map<String, String> headers;

  @override
  State<_AttachmentViewerPage> createState() =>
      _AttachmentViewerPageState();
}

class _AttachmentViewerPageState
    extends State<_AttachmentViewerPage> {
  late final PageController _pageController;

  late int _currentIndex;

  @override
  void initState() {
    super.initState();

    _currentIndex = widget.initialIndex;

    _pageController = PageController(
      initialPage: widget.initialIndex,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Uint8List? _getImageBytes(
    Map<String, dynamic> attachment,
  ) {
    final rawValue =
        attachment['file'] ??
        attachment['fileData'] ??
        attachment['content'];

    if (rawValue == null) return null;

    if (rawValue is Uint8List) return rawValue;

    if (rawValue is List<int>) {
      return Uint8List.fromList(rawValue);
    }

    var encoded = rawValue.toString().trim();

    if (encoded.isEmpty) return null;

    if (encoded.startsWith('data:')) {
      final commaIndex = encoded.indexOf(',');

      if (commaIndex != -1) {
        encoded = encoded.substring(commaIndex + 1);
      }
    }

    encoded = encoded.replaceAll(
      RegExp(r'\s+'),
      '',
    );

    try {
      final bytes = base64Decode(
        base64.normalize(encoded),
      );

      return bytes.isEmpty
          ? null
          : Uint8List.fromList(bytes);
    } catch (error) {
      debugPrint('Viewer Base64 error: $error');
      return null;
    }
  }

  String? _getImageUrl(
    Map<String, dynamic> attachment,
  ) {
    final path = (
      attachment['downloadUrl'] ??
      attachment['url'] ??
      attachment['imageUrl'] ??
      attachment['filePath'] ??
      attachment['path'] ??
      ''
    ).toString().trim();

    if (path.isEmpty) return null;

    final normalizedPath =
        path.replaceAll('\\', '/');

    final uri = Uri.tryParse(normalizedPath);

    if (uri != null &&
        (uri.scheme == 'http' ||
         uri.scheme == 'https')) {
      return uri.toString();
    }

    final absolutePath =
        normalizedPath.startsWith('/')
            ? normalizedPath
            : '/$normalizedPath';

    final encodedPath = absolutePath
        .split('/')
        .map(Uri.encodeComponent)
        .join('/');

    return Uri.parse(widget.baseUrl)
        .resolve(encodedPath)
        .toString();
  }

  Widget _buildFullImage(
    Map<String, dynamic> attachment,
  ) {
    final bytes = _getImageBytes(attachment);

    if (bytes != null) {
      return Image.memory(
        bytes,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _errorImage();
        },
      );
    }

    final url = _getImageUrl(attachment);

    if (url == null) {
      return _errorImage();
    }

    return Image.network(
      url,
      headers: widget.headers,
      fit: BoxFit.contain,
      loadingBuilder: (
        context,
        child,
        progress,
      ) {
        if (progress == null) return child;

        return const Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        debugPrint('Viewer image error: $error');
        return _errorImage();
      },
    );
  }

  Widget _errorImage() {
    return const Center(
      child: Icon(
        Icons.broken_image_outlined,
        color: Colors.white54,
        size: 55,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),

        title: Text(
          'Image ${_currentIndex + 1} '
          'of ${widget.attachments.length}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),

      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: widget.attachments.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4,
                  child: Center(
                    child: _buildFullImage(
                      widget.attachments[index],
                    ),
                  ),
                );
              },
            ),

               if (widget.attachments.length > 1)
              Positioned(
                bottom: 25,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white12,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_currentIndex + 1} / ${widget.attachments.length}',
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ==============================================
// TOP TOGGLE
// ==============================================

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
        decoration:
            TicketDashboardStyles.toggleDecoration(
          value: value,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: value
              ? Alignment.centerRight
              : Alignment.centerLeft,
          child: Container(
            width: 22,
            height: 22,
            decoration:
                TicketDashboardStyles.toggleCircleDecoration(
              value: value,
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