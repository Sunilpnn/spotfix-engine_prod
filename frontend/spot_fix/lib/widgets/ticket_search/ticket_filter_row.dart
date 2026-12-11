import 'package:flutter/material.dart';

class TicketFilterRow extends StatelessWidget {
  final String selectedType;
  final DateTime? selectedDate;
  final List<String> ticketTypes;
  final ValueChanged<String> onTypeChanged;
  final VoidCallback onPickDate;
  final VoidCallback onResetAll;
  final bool hasActiveFilters;

  const TicketFilterRow({
    super.key,
    required this.selectedType,
    required this.selectedDate,
    required this.ticketTypes,
    required this.onTypeChanged,
    required this.onPickDate,
    required this.onResetAll,
    required this.hasActiveFilters,
  });

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2630),
              borderRadius: BorderRadius.circular(10),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedType,
                dropdownColor: const Color(0xFF1E2630),
                style: const TextStyle(color: Colors.white),
                items: ticketTypes.map((type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type == 'ALL' ? 'All Types' : type),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) onTypeChanged(value);
                },
              ),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: onPickDate,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.calendar_today, size: 16),
            label: Text(
              selectedDate == null ? 'Select Date' : _formatDate(selectedDate!),
            ),
          ),
          if (hasActiveFilters) ...[
            const SizedBox(width: 8),
            TextButton(
              onPressed: onResetAll,
              child: const Text(
                'Clear',
                style: TextStyle(color: Colors.lightBlueAccent),
              ),
            ),
          ],
        ],
      ),
    );
  }
}