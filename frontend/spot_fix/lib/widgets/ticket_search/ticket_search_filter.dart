class TicketSearchFilter {
  final String query;
  final String selectedType;
  final DateTime? selectedDate;

  const TicketSearchFilter({
    this.query = '',
    this.selectedType = 'ALL',
    this.selectedDate,
  });

  bool get hasActiveFilters =>
      query.trim().isNotEmpty ||
      selectedType != 'ALL' ||
      selectedDate != null;

  TicketSearchFilter copyWith({
    String? query,
    String? selectedType,
    DateTime? selectedDate,
    bool clearDate = false,
  }) {
    return TicketSearchFilter(
      query: query ?? this.query,
      selectedType: selectedType ?? this.selectedType,
      selectedDate: clearDate ? null : (selectedDate ?? this.selectedDate),
    );
  }
}