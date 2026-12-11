import 'package:dio/dio.dart';

class TicketSearchResult {
  final String id;
  final String author;
  final String category;
  final String status;
  final String titleOrDescription;
  final DateTime? createdAt;

  const TicketSearchResult({
    required this.id,
    required this.author,
    required this.category,
    required this.status,
    required this.titleOrDescription,
    this.createdAt,
  });
}

class TicketSearchService {
  final Dio dio;

  TicketSearchService({required this.dio});

  /// Maps UI search inputs to JHipster TicketCriteria + Pageable query params.
  /// Adjust category values to match your backend `TicketCategory` enum.
  Future<List<TicketSearchResult>> searchTickets({
    String? query,
    String? category,
    DateTime? createdFromDate,
    int page = 0,
    int size = 20,
  }) async {
    final Map<String, dynamic> queryParams = <String, dynamic>{
      'page': page,
      'size': size,
      'sort': 'id,desc',
    };

    final String trimmed = (query ?? '').trim();
    if (trimmed.isNotEmpty) {
      final String withoutHash =
          trimmed.startsWith('#') ? trimmed.substring(1).trim() : trimmed;
      final int? parsedId = int.tryParse(withoutHash);

      if (parsedId != null) {
        queryParams['id.equals'] = parsedId;
      } else {
        // TicketCriteria exposes title (StringFilter)
        queryParams['title.contains'] = trimmed;
      }
    }

    if (category != null && category.isNotEmpty && category != 'ALL') {
      // Maps to TicketCriteria.category (TicketCategoryFilter)
      queryParams['category.equals'] = category;
    }

    if (createdFromDate != null) {
      // TicketCriteria exposes createdDate (InstantFilter)
      final DateTime startOfDayUtc = DateTime.utc(
        createdFromDate.year,
        createdFromDate.month,
        createdFromDate.day,
      );
      queryParams['createdDate.greaterThanOrEqual'] =
          startOfDayUtc.toIso8601String();
    }

    final Response<dynamic> response = await dio.get(
      '/api/tickets',
      queryParameters: queryParams,
    );

    final List<dynamic> rawList = response.data is List
        ? response.data as List<dynamic>
        : (response.data is Map<String, dynamic> &&
                response.data['content'] is List
            ? response.data['content'] as List<dynamic>
            : <dynamic>[]);

    return rawList.map((item) {
      final Map<String, dynamic> map =
          item is Map<String, dynamic> ? item : <String, dynamic>{};
      final String? rawDate =
          (map['createdDate'] ?? map['createdAt'])?.toString();

      final String displayText =
          (map['title'] ?? map['description'] ?? '').toString();

      final String reportedBy =
          (map['reportedByLogin'] ??
                  map['reportedById'] ??
                  map['author'] ??
                  map['createdBy'] ??
                  '@user')
              .toString();

      return TicketSearchResult(
        id: map['id']?.toString() ?? '',
        author: reportedBy.startsWith('@') || reportedBy == '@user'
            ? reportedBy
            : '@$reportedBy',
        category: (map['category'] ?? map['type'] ?? 'OTHER').toString(),
        status: (map['status'] ?? 'OPEN').toString(),
        titleOrDescription: displayText,
        createdAt: rawDate != null ? DateTime.tryParse(rawDate) : null,
      );
    }).toList();
  }
}