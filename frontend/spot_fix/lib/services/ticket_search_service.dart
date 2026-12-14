import 'dart:math' as math;

import 'package:dio/dio.dart';

class TicketSearchResult {
  final String id;
  final String author;
  final String category;
  final String status;
  final String priority;
  final String wardLabel;
  final String titleOrDescription;
  final DateTime? createdAt;
  final double? distanceKm;
  final Map<String, dynamic> rawData;

  const TicketSearchResult({
    required this.id,
    required this.author,
    required this.category,
    required this.status,
    required this.priority,
    required this.wardLabel,
    required this.titleOrDescription,
    this.createdAt,
    this.distanceKm,
    this.rawData = const {},
  });
}

class TicketSearchService {
  final Dio dio;

  TicketSearchService({required this.dio});

  static const List<String> allCategories = <String>[
    'ALL',
    'ROAD_DAMAGE',
    'WATER_SUPPLY',
    'STREET_LIGHT',
    'DRAINAGE',
    'GARBAGE',
    'ELECTRICITY',
    'TREE',
    'HEALTH_AND_SANITATION',
    'PUBLIC_INFRASTRUCTURE',
    'OTHER',
  ];

  static const List<String> allStatuses = <String>[
    'ALL',
    'OPEN',
    'SUBMITTED',
    'IN_PROGRESS',
    'RESOLVED',
    'CLOSED',
  ];

  static const List<String> allPriorities = <String>[
    'ALL',
    'LOW',
    'MEDIUM',
    'HIGH',
    'URGENT',
  ];

  Future<List<TicketSearchResult>> searchTickets({
    String? query,
    String? category,
    String? status,
    String? priority,
    int? wardId,
    String? wardName,
    DateTime? createdFromDate,
    DateTime? createdToDate,
    double? latitude,
    double? longitude,
    double? radiusKm,
    bool sortByNearest = false,
    int page = 0,
    int size = 50,
  }) async {
    final String trimmed = (query ?? '').trim();
    final String withoutHash =
        trimmed.startsWith('#') ? trimmed.substring(1).trim() : trimmed;
    final int? parsedId =
        withoutHash.isNotEmpty ? int.tryParse(withoutHash) : null;

    final Map<String, dynamic> queryParams = <String, dynamic>{
      'page': page,
      'size': size,
      'sort': 'createdDate,desc',
      'deleted.equals': false,
    };

    if (parsedId != null) {
      queryParams['id.equals'] = parsedId;
    } else if (trimmed.isNotEmpty) {
      queryParams['description.contains'] = trimmed;
    }

    if (category != null && category.isNotEmpty && category != 'ALL') {
      queryParams['category.equals'] = category;
    }

    if (status != null && status.isNotEmpty && status != 'ALL') {
      queryParams['status.equals'] = status;
    }

    if (priority != null && priority.isNotEmpty && priority != 'ALL') {
      queryParams['priority.equals'] = priority;
    }

    if (wardId != null) {
      queryParams['wardId.equals'] = wardId;
    }

    if (wardName != null && wardName.trim().isNotEmpty) {
      queryParams['wardName.contains'] = wardName.trim();
    }

    if (createdFromDate != null) {
      final DateTime startOfDayUtc = DateTime.utc(
        createdFromDate.year,
        createdFromDate.month,
        createdFromDate.day,
      );
      queryParams['createdDate.greaterThanOrEqual'] =
          startOfDayUtc.toIso8601String();
    }

    if (createdToDate != null) {
      final DateTime endOfDayUtc = DateTime.utc(
        createdToDate.year,
        createdToDate.month,
        createdToDate.day,
        23,
        59,
        59,
      );
      queryParams['createdDate.lessThanOrEqual'] =
          endOfDayUtc.toIso8601String();
    }

    if (latitude != null && longitude != null && radiusKm != null) {
      queryParams['latitude'] = latitude;
      queryParams['longitude'] = longitude;
      queryParams['radiusKm'] = radiusKm;
    }

    final Response<dynamic> response = await dio.get<dynamic>(
      '/api/tickets',
      queryParameters: queryParams,
    );

    final List<TicketSearchResult> results = _parseTickets(
      response.data,
      userLat: latitude,
      userLon: longitude,
    );

    if (latitude != null && longitude != null && radiusKm != null) {
      final filtered = results.where((item) {
        if (item.distanceKm == null) return true;
        return item.distanceKm! <= radiusKm;
      }).toList();

      if (sortByNearest) {
        filtered.sort((a, b) {
          final da = a.distanceKm ?? double.infinity;
          final db = b.distanceKm ?? double.infinity;
          return da.compareTo(db);
        });
      }
      return filtered;
    }

    return results;
  }

  List<TicketSearchResult> _parseTickets(
    dynamic data, {
    double? userLat,
    double? userLon,
  }) {
    final List<dynamic> rawList = data is List
        ? data
        : (data is Map<String, dynamic> && data['content'] is List
            ? data['content'] as List<dynamic>
            : <dynamic>[]);

    return rawList.map((item) {
      final Map<String, dynamic> map =
          item is Map ? Map<String, dynamic>.from(item) : <String, dynamic>{};

      final String? rawDate =
          (map['createdDate'] ?? map['createdAt'])?.toString();

      final String description = (map['description'] ?? '').toString().trim();
      final String title = (map['title'] ?? '').toString().trim();
      final String displayText = description.isNotEmpty
          ? (title.isNotEmpty && title.toLowerCase() != description.toLowerCase()
              ? '$title — $description'
              : description)
          : title;

      final dynamic reportedByObj = map['reportedBy'];
      final String? nestedLogin = reportedByObj is Map
          ? reportedByObj['login']?.toString()
          : null;

      final String reportedBy = (nestedLogin ??
              map['reportedByLogin'] ??
              map['author'] ??
              map['createdBy'] ??
              map['reportedById'] ??
              '@user')
          .toString();

      final dynamic wardObj = map['ward'];
      final String wardLabel = wardObj is Map
          ? (wardObj['name'] ?? wardObj['wardNumber'] ?? wardObj['id'] ?? '')
              .toString()
          : (map['wardName'] ?? '').toString();

      final dynamic locationObj = map['location'];
      final double? ticketLat = _toDouble(
        (locationObj is Map ? locationObj['latitude'] : null) ??
            map['latitude'],
      );
      final double? ticketLon = _toDouble(
        (locationObj is Map ? locationObj['longitude'] : null) ??
            map['longitude'],
      );

      double? distanceKm;
      if (userLat != null &&
          userLon != null &&
          ticketLat != null &&
          ticketLon != null) {
        distanceKm = _haversineKm(userLat, userLon, ticketLat, ticketLon);
      }

      return TicketSearchResult(
        id: map['id']?.toString() ?? '',
        author: reportedBy.startsWith('@') || reportedBy == '@user'
            ? reportedBy
            : '@$reportedBy',
        category: (map['category'] ?? map['type'] ?? 'OTHER').toString(),
        status: (map['status'] ?? 'OPEN').toString(),
        priority: (map['priority'] ?? 'MEDIUM').toString(),
        wardLabel: wardLabel,
        titleOrDescription: displayText,
        createdAt: rawDate != null ? DateTime.tryParse(rawDate) : null,
        distanceKm: distanceKm,
        rawData: map,
      );
    }).toList();
  }

  double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  double _haversineKm(double lat1, double lon1, double lat2, double lon2) {
    const double earthRadiusKm = 6371.0;
    final double dLat = _degToRad(lat2 - lat1);
    final double dLon = _degToRad(lon2 - lon1);
    final double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degToRad(lat1)) *
            math.cos(_degToRad(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusKm * c;
  }

  double _degToRad(double deg) => deg * (math.pi / 180.0);
}