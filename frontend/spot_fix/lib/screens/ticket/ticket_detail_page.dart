import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

import '../../services/token_storage.dart';

class TicketDetailPage extends StatefulWidget {
  final String ticketId;
  final Map<String, dynamic>? initialTicket;
  final String? baseUrl;
  final double? distanceKm;

  const TicketDetailPage({
    super.key,
    required this.ticketId,
    this.initialTicket,
    this.baseUrl,
    this.distanceKm,
  });

  @override
  State<TicketDetailPage> createState() => _TicketDetailPageState();
}

class _TicketDetailPageState extends State<TicketDetailPage> {
  late final Openapi _openapi;
  final TokenStorage _tokenStorage = TokenStorage();

  bool _isLoading = true;
  String? _error;
  String? _token;

  Map<String, dynamic> _ticket = {};
  List<Map<String, dynamic>> _attachments = [];
  List<Map<String, dynamic>> _statusHistory = [];
  List<Map<String, dynamic>> _comments = [];

  String get _effectiveBaseUrl {
    final custom = widget.baseUrl?.trim();
    if (custom != null && custom.isNotEmpty) {
      return custom;
    }
    return Openapi.basePath;
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialTicket != null) {
      _ticket = Map<String, dynamic>.from(widget.initialTicket!);
    }

    final dio = Dio(
      BaseOptions(
        baseUrl: _effectiveBaseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _tokenStorage.readAccessToken();
          if (token != null && token.isNotEmpty) {
            _token = token;
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );

    _openapi = Openapi(dio: dio);
    _loadAllDetails();
  }

  @override
  void dispose() {
    _openapi.dio.close();
    super.dispose();
  }

  Future<void> _loadAllDetails() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final id = widget.ticketId;

    try {
      final ticketRes = await _openapi.dio.get<dynamic>('/api/tickets/$id');
      if (ticketRes.data is Map) {
        _ticket = Map<String, dynamic>.from(ticketRes.data as Map);
      }

      final results = await Future.wait([
        _safeGetList('/api/attachments', {'ticketId.equals': id, 'size': 50}),
        _safeGetList('/api/ticket-status-histories', {
          'ticketId.equals': id,
          'sort': 'createdDate,desc',
          'size': 50,
        }),
        _safeGetList('/api/comments', {
          'ticketId.equals': id,
          'sort': 'createdDate,asc',
          'size': 50,
        }),
      ]);

      if (!mounted) return;
      setState(() {
        _attachments = results[0];
        _statusHistory = results[1];
        _comments = results[2];
        _isLoading = false;
      });
    } on DioException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error =
            'Could not load full ticket details (${e.response?.statusCode ?? e.type.name}).';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Unexpected error: $e';
      });
    }
  }

  Future<List<Map<String, dynamic>>> _safeGetList(
    String path,
    Map<String, dynamic> queryParameters,
  ) async {
    try {
      final res = await _openapi.dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
      );
      final data = res.data;
      if (data is List) {
        return data
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
    } catch (e) {
      debugPrint('[TicketDetail] Failed $path: $e');
    }
    return [];
  }

  Uint8List? _decodeBase64(Map<String, dynamic> att) {
    final raw = att['file'] ?? att['fileData'] ?? att['content'];
    if (raw == null) return null;
    if (raw is Uint8List) return raw;
    if (raw is List<int>) return Uint8List.fromList(raw);
    var encoded = raw.toString().trim();
    if (encoded.isEmpty) return null;
    if (encoded.startsWith('data:')) {
      final idx = encoded.indexOf(',');
      if (idx != -1) encoded = encoded.substring(idx + 1);
    }
    try {
      return base64Decode(
        base64.normalize(encoded.replaceAll(RegExp(r'\s+'), '')),
      );
    } catch (_) {
      return null;
    }
  }

  String? _resolveAttachmentUrl(Map<String, dynamic> att) {
    final raw = (att['downloadUrl'] ??
            att['url'] ??
            att['imageUrl'] ??
            att['filePath'] ??
            att['path'] ??
            '')
        .toString()
        .trim();
    if (raw.isEmpty) return null;
    final uri = Uri.tryParse(raw.replaceAll('\\', '/'));
    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return uri.toString();
    }
    final normalized = raw.startsWith('/') ? raw : '/$raw';
    return Uri.parse(_effectiveBaseUrl).resolve(normalized).toString();
  }

  Widget _buildAttachmentGallery() {
    if (_attachments.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Attachments (${_attachments.length})'),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _attachments.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final att = _attachments[index];
              final bytes = _decodeBase64(att);
              final url = _resolveAttachmentUrl(att);

              Widget imageWidget;
              if (bytes != null && bytes.isNotEmpty) {
                imageWidget = Image.memory(bytes, fit: BoxFit.cover);
              } else if (url != null) {
                imageWidget = Image.network(
                  url,
                  headers: _token != null
                      ? {'Authorization': 'Bearer $_token'}
                      : {},
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.broken_image, color: Colors.white38),
                  ),
                );
              } else {
                imageWidget = const Center(
                  child: Icon(Icons.attachment, color: Colors.white54),
                );
              }

              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 280,
                  color: const Color(0xFF1E2630),
                  child: imageWidget,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.lightBlueAccent,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _infoRow(String label, dynamic value) {
    if (value == null) return const SizedBox.shrink();
    final str = value.toString().trim();
    if (str.isEmpty || str == 'null') return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 145,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              str,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _nestedName(dynamic obj, List<String> keys) {
    if (obj is Map) {
      for (final k in keys) {
        final v = obj[k];
        if (v != null && v.toString().trim().isNotEmpty) {
          return v.toString();
        }
      }
      if (obj['id'] != null) return '#${obj['id']}';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final reportedBy = _ticket['reportedBy'];
    final location = _ticket['location'];
    final ward = _ticket['ward'];
    final department = _ticket['assignedDepartment'];

    final reporterText = _nestedName(reportedBy, ['login', 'firstName', 'email']);
    final wardText = _nestedName(ward, ['name', 'wardName']);
    final deptText = _nestedName(department, ['name', 'departmentName']);
    final addressText =
        _nestedName(location, ['address', 'landmark', 'placeName']);
    final lat = location is Map ? location['latitude'] : _ticket['latitude'];
    final lon = location is Map ? location['longitude'] : _ticket['longitude'];

    return Scaffold(
      backgroundColor: const Color(0xFF141A21),
      appBar: AppBar(
        backgroundColor: const Color(0xFF141A21),
        title: Text('Ticket #${widget.ticketId}'),
      ),
      body: RefreshIndicator(
        onRefresh: _loadAllDetails,
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: LinearProgressIndicator(),
              ),
            if (_error != null)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _error!,
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2630),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(
                        label: Text(
                          (_ticket['status'] ?? 'OPEN')
                              .toString()
                              .replaceAll('_', ' '),
                        ),
                        backgroundColor:
                            Colors.lightBlueAccent.withValues(alpha: 0.2),
                        labelStyle: const TextStyle(
                          color: Colors.lightBlueAccent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (widget.distanceKm != null)
                        Text(
                          '${widget.distanceKm!.toStringAsFixed(2)} km away',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if ((_ticket['title'] ?? '').toString().trim().isNotEmpty)
                    Text(
                      _ticket['title'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    (_ticket['description'] ?? 'No description provided.')
                        .toString(),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14.5,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildAttachmentGallery(),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2630),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle('Complete Ticket Information'),
                  _infoRow('Ticket ID', '#${_ticket['id'] ?? widget.ticketId}'),
                  _infoRow('Category', _ticket['category']),
                  _infoRow('Status', _ticket['status']),
                  _infoRow('Priority', _ticket['priority']),
                  _infoRow('Visibility', _ticket['visibility']),
                  _infoRow(
                    'Reported By',
                    reporterText.isNotEmpty
                        ? reporterText
                        : _ticket['createdBy'],
                  ),
                  _infoRow('Ward', wardText),
                  _infoRow('Department', deptText),
                  _infoRow('Address / Landmark', addressText),
                  if (lat != null && lon != null)
                    _infoRow('GPS Coordinates', '$lat, $lon'),
                  _infoRow('Created Date', _ticket['createdDate']),
                  _infoRow(
                    'Last Modified',
                    _ticket['lastModifiedDate'] ?? _ticket['updatedDate'],
                  ),
                  _infoRow(
                    'Expected Resolution',
                    _ticket['expectedResolutionDate'],
                  ),
                  _infoRow('Resolved Date', _ticket['resolvedDate']),
                  _infoRow(
                    'Upvotes / Votes',
                    _ticket['upvoteCount'] ?? _ticket['voteCount'],
                  ),
                  _infoRow('AI Confidence', _ticket['aiConfidence']),
                  _infoRow('AI Duplicate', _ticket['aiDuplicate']),
                  _infoRow('Duplicate Score', _ticket['duplicateScore']),
                ],
              ),
            ),
            if (_statusHistory.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E2630),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle('Status History (${_statusHistory.length})'),
                    ..._statusHistory.map((h) {
                      final status =
                          (h['newStatus'] ?? h['status'] ?? '').toString();
                      final remark =
                          (h['remarks'] ?? h['comment'] ?? h['reason'] ?? '')
                              .toString();
                      final date =
                          (h['changedDate'] ?? h['createdDate'] ?? '')
                              .toString();
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.timeline,
                          color: Colors.lightBlueAccent,
                        ),
                        title: Text(
                          status.replaceAll('_', ' '),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          [
                            if (remark.isNotEmpty) remark,
                            if (date.isNotEmpty) date,
                          ].join(' · '),
                          style: const TextStyle(color: Colors.white60),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2630),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle('Comments (${_comments.length})'),
                  if (_comments.isEmpty)
                    const Text(
                      'No comments yet.',
                      style: TextStyle(color: Colors.white54),
                    )
                  else
                    ..._comments.map((c) {
                      final body =
                          (c['content'] ?? c['text'] ?? c['comment'] ?? '')
                              .toString();
                      final author =
                          _nestedName(c['author'] ?? c['user'], ['login'])
                              .ifEmpty((c['createdBy'] ?? 'User').toString());
                      final date = (c['createdDate'] ?? '').toString();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '@$author ${date.isNotEmpty ? '· $date' : ''}',
                              style: const TextStyle(
                                color: Colors.lightBlueAccent,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              body,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on String {
  String ifEmpty(String fallback) => trim().isEmpty ? fallback : this;
}