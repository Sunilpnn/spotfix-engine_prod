
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import '../home/ticket_dashboard_styles.dart';

class UserTicketsPage extends StatefulWidget {
  const UserTicketsPage({
    super.key,
    this.baseUrl,
    this.token,
    this.username,
    this.userId,
    this.pageSize = 10,
  });

  final String? baseUrl;
  final String? token;
  final String? username;
  final dynamic userId;
  final int pageSize;

  @override
  State<UserTicketsPage> createState() => _UserTicketsPageState();
}

class _UserTicketsPageState extends State<UserTicketsPage> {
  late final Openapi _openapi;

  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _tickets = [];

  int _page = 0;

  bool _isLoading = false;
  bool _hasMore = true;

  String? _error;

  String? _currentLogin;
  dynamic _currentUserId;

  // --------------------------------------------------
  // BASE URL
  // --------------------------------------------------

  String get _baseUrl {
    final value = widget.baseUrl?.trim();

    if (value != null && value.isNotEmpty) {
      return value;
    }

    return Openapi.basePath;
  }

  // --------------------------------------------------
  // AUTHENTICATION TOKEN
  // --------------------------------------------------

  String? get _bearerToken {
    final value = widget.token?.trim();

    if (value == null || value.isEmpty) {
      return null;
    }

    return value;
  }

  Map<String, String> get _imageHeaders {
    final token = _bearerToken;

    if (token == null) {
      return {};
    }

    return {
      'Authorization': 'Bearer $token',
    };
  }

  // --------------------------------------------------
  // INITIALIZATION
  // --------------------------------------------------

  @override
  void initState() {
    super.initState();

    _currentLogin = widget.username?.trim();
    _currentUserId = widget.userId;

    final token = _bearerToken;

    final dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          if (token != null)
            'Authorization': 'Bearer $token',
        },
      ),
    );

    _openapi = Openapi(dio: dio);

    _scrollController.addListener(_onScroll);

    _initializeAndLoad();
  }

  Future<void> _initializeAndLoad() async {
    await _resolveCurrentUserIfNeeded();

    if (!mounted) return;

    await _loadUserTickets(refresh: true);
  }

  // --------------------------------------------------
  // GET CURRENT LOGGED-IN USER
  // --------------------------------------------------

  Future<void> _resolveCurrentUserIfNeeded() async {
    if ((_currentLogin != null && _currentLogin!.isNotEmpty) ||
        _currentUserId != null) {
      return;
    }

    if (_bearerToken == null) return;

    try {
      final response = await _openapi.dio.get<dynamic>(
        '/api/account',
      );

      final data = response.data;

      if (data is Map) {
        _currentLogin = data['login']?.toString();
        _currentUserId = data['id'];
      }
    } on DioException catch (error) {
      debugPrint(
        'Could not fetch /api/account: ${error.message}',
      );
    } catch (error) {
      debugPrint('User resolution error: $error');
    }
  }

  // --------------------------------------------------
  // SCROLL PAGINATION
  // --------------------------------------------------

  void _onScroll() {
    if (!_scrollController.hasClients ||
        _isLoading ||
        !_hasMore) {
      return;
    }

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 350) {
      _loadUserTickets();
    }
  }

  // --------------------------------------------------
  // CHECK CURRENT USER TICKET
  // --------------------------------------------------

  bool _belongsToCurrentUser(
    Map<String, dynamic> ticketMap,
  ) {
    final reporterValue = ticketMap['reportedBy'];

    final Map<String, dynamic>? reporterMap =
        reporterValue is Map
            ? Map<String, dynamic>.from(reporterValue)
            : null;

    final ticketLogin =
        reporterMap?['login']?.toString() ??
        ticketMap['createdBy']?.toString();

    final ticketUserId =
        reporterMap?['id']?.toString() ??
        ticketMap['reportedById']?.toString();

    // Match using user ID.

    if (_currentUserId != null &&
        ticketUserId != null &&
        ticketUserId == _currentUserId.toString()) {
      return true;
    }

    // Match using username.

    if (_currentLogin != null &&
        _currentLogin!.isNotEmpty &&
        ticketLogin != null &&
        ticketLogin.toLowerCase() ==
            _currentLogin!.toLowerCase()) {
      return true;
    }

    // If the current user is not available,
    // allow backend-filtered results through.

    return _currentUserId == null &&
        (_currentLogin == null || _currentLogin!.isEmpty);
  }

  // --------------------------------------------------
  // LOAD TICKET ATTACHMENTS
  // --------------------------------------------------

  Future<List<Map<String, dynamic>>> _loadAttachments(
    dynamic ticketId,
  ) async {
    if (ticketId == null) {
      return [];
    }

    final parsedTicketId = int.tryParse(
      ticketId.toString(),
    );

    if (parsedTicketId == null) {
      return [];
    }

    try {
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

      return rows
          .whereType<Map>()
          .map(
            (row) => Map<String, dynamic>.from(row),
          )
          .toList();
    } on DioException catch (error) {
      debugPrint(
        'Attachment API error: ${error.message}',
      );

      return [];
    } catch (error) {
      debugPrint('Attachment error: $error');

      return [];
    }
  }

  // --------------------------------------------------
  // FETCH ATTACHMENTS FOR EACH TICKET
  // --------------------------------------------------

  Future<void> _fetchAttachmentsForTicket(
    Map<String, dynamic> ticket,
  ) async {
    final ticketId = ticket['id'];

    final attachments = await _loadAttachments(ticketId);

    if (!mounted) return;

    final index = _tickets.indexWhere(
      (item) => item['id'] == ticketId,
    );

    if (index == -1) return;

    setState(() {
      _tickets[index]['attachments'] = attachments;

      _tickets[index]['attachmentsLoading'] = false;
    });
  }

  // --------------------------------------------------
  // LOAD USER TICKETS
  // --------------------------------------------------

  Future<void> _loadUserTickets({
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
      if (mounted) {
        setState(() {});
      }

      return;
    }

    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      final queryParams = <String, dynamic>{
        'page': _page,
        'size': widget.pageSize,
        'sort': 'createdDate,desc',
      };

      // Filter using current user ID when available.

      if (_currentUserId != null) {
        queryParams['reportedById.equals'] =
            _currentUserId;
      }

      debugPrint('Loading tickets: $queryParams');

      final response =
          await _openapi.dio.get<List<dynamic>>(
        '/api/tickets',
        queryParameters: queryParams,
      );

      final rows = response.data ?? [];

      final List<Map<String, dynamic>> loadedTickets = [];

      for (final item in rows) {
        if (item is! Map) continue;

        final ticketMap =
            Map<String, dynamic>.from(item);

        // Only show current user's tickets.

        if (!_belongsToCurrentUser(ticketMap)) {
          continue;
        }

        final ticketId = ticketMap['id'];

        final reporterValue = ticketMap['reportedBy'];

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
              ticketMap['createdBy']?.toString() ??
              _currentLogin ??
              'Spot Fix user',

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

      // Fetch attachments separately.

      for (final ticket in loadedTickets) {
        _fetchAttachmentsForTicket(ticket);
      }

      debugPrint(
        'Successfully loaded ${loadedTickets.length} user tickets.',
      );
    } on DioException catch (error) {
      if (!mounted) return;

      debugPrint('Ticket API error: ${error.message}');

      debugPrint(
        'Response: ${error.response?.data}',
      );

      setState(() {
        _isLoading = false;

        _error =
            'Could not load your tickets '
            '(${error.response?.statusCode ?? error.type.name}).';
      });
    } catch (error) {
      if (!mounted) return;

      debugPrint('Unexpected ticket error: $error');

      setState(() {
        _isLoading = false;

        _error = 'Unexpected error: $error';
      });
    }
  }

  // --------------------------------------------------
  // GET MAP VALUE
  // --------------------------------------------------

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

  // --------------------------------------------------
  // BASE64 IMAGE DECODING
  // --------------------------------------------------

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
      debugPrint('Image decoding error: $error');
    }

    return null;
  }

  // --------------------------------------------------
  // GET IMAGE URL
  // --------------------------------------------------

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

    final normalizedPath = path.replaceAll('\\', '/');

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

    return baseUri.resolve(absolutePath).toString();
  }

  // --------------------------------------------------
  // BUILD ATTACHMENT IMAGE
  // --------------------------------------------------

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
        errorBuilder: (_, __, ___) {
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
      loadingBuilder: (_, child, progress) {
        if (progress == null) {
          return child;
        }

        return const Center(
          child: CircularProgressIndicator(),
        );
      },
      errorBuilder: (_, __, ___) {
        return _brokenImage();
      },
    );
  }

  // --------------------------------------------------
  // BROKEN IMAGE
  // --------------------------------------------------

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

  // --------------------------------------------------
  // STATUS CHIP
  // --------------------------------------------------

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

  // --------------------------------------------------
  // TICKET CARD
  // --------------------------------------------------

  Widget _ticketCard(
    Map<String, dynamic> ticket,
  ) {
    final status = _value(
      ticket,
      ['status'],
      fallback: 'SUBMITTED',
    );

    final reporter = _value(
      ticket,
      ['createdBy'],
      fallback: 'Spot Fix user',
    );

    final ticketNo = _value(
      ticket,
      ['ticketNumber', 'id'],
      fallback: 'New',
    );

    final description = _value(
      ticket,
      ['description', 'title'],
      fallback: 'No description provided.',
    );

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
      decoration:
          TicketDashboardStyles.cardDecoration(),
      child: Padding(
        padding: const EdgeInsets.all(
          TicketDashboardStyles.cardPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                        style: TicketDashboardStyles
                            .ticketNumber,
                      ),
                    ],
                  ),
                ),

                _statusChip(status),
              ],
            ),

            const SizedBox(height: 10),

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
              ClipRRect(
                borderRadius: BorderRadius.circular(
                  TicketDashboardStyles.imageRadius,
                ),
                child: AspectRatio(
                  aspectRatio: 1.55,
                  child: _buildAttachmentImage(
                    attachments.first,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            const SizedBox(height: 12),

            Text(
              description,
              style: TicketDashboardStyles.description,
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // EMPTY / ERROR MESSAGE
  // --------------------------------------------------

  Widget _messageState({
    required IconData icon,
    required String message,
    required String buttonLabel,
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
            child: Text(buttonLabel),
          ),
        ),
      ],
    );
  }

  // --------------------------------------------------
  // BUILD BODY
  // --------------------------------------------------

  Widget _buildBody() {
    if (_tickets.isEmpty && _isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_tickets.isEmpty && _error != null) {
      return _messageState(
        icon: Icons.cloud_off_rounded,
        message: _error!,
        buttonLabel: 'Try again',
        onPressed: () {
          _loadUserTickets(refresh: true);
        },
      );
    }

    if (_tickets.isEmpty) {
      return _messageState(
        icon: Icons.inbox_outlined,
        message: 'You have not raised any tickets yet.',
        buttonLabel: 'Reload',
        onPressed: () {
          _loadUserTickets(refresh: true);
        },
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
        // Pagination footer.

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
                    onPressed: () {
                      _loadUserTickets();
                    },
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

  // --------------------------------------------------
  // DISPOSE
  // --------------------------------------------------

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);

    _scrollController.dispose();

    _openapi.dio.close();

    super.dispose();
  }

  // --------------------------------------------------
  // BUILD SCREEN
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          TicketDashboardStyles.background,

      appBar: AppBar(
        backgroundColor:
            TicketDashboardStyles.appBar,
        elevation: 0,
        title: const Text(
          'My Tickets',
          style: TicketDashboardStyles.appTitle,
        ),
      ),

      body: RefreshIndicator(
        color: TicketDashboardStyles.primary,
        backgroundColor: TicketDashboardStyles.card,
        onRefresh: () {
          return _loadUserTickets(refresh: true);
        },
        child: _buildBody(),
      ),
    );
  }
}
