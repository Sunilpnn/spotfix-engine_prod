import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:spot_fix/screens/home/ticket_dashboard_page.dart';
import 'package:spot_fix/screens/home/ticket_dashboard_styles.dart';
import 'package:spot_fix/screens/profile/user_profile_page.dart';
import 'package:spot_fix/services/api_client.dart';

class PresidentDashboardPage extends StatefulWidget {
  const PresidentDashboardPage({super.key});

  @override
  State<PresidentDashboardPage> createState() => _PresidentDashboardPageState();
}

class _PresidentDashboardPageState extends State<PresidentDashboardPage> {
List<Map<String, dynamic>> _tickets = [];
bool _isLoading = true;
String? _error;
String _selectedFilter = 'ALL';

@override
void initState() {
super.initState();
_loadTickets();
}

Future<void> _loadTickets() async {
setState(() {
_isLoading = true;
_error = null;
});
try {
final response = await ApiClient.instance.dio.get<List<dynamic>>(
'/api/tickets',
queryParameters: {'page': 0, 'size': 50, 'sort': 'createdDate,desc'},
);
final rows = response.data ?? [];
setState(() {
_tickets = rows
.whereType<Map>()
.map((e) => Map<String, dynamic>.from(e))
.toList();
_isLoading = false;
});
} catch (e) {
setState(() {
_error = 'Failed to load Panchayat tickets.';
_isLoading = false;
});
}
}

Future<void> _updateTicketStatus(int id, String newStatus) async {
try {
await ApiClient.instance.dio.patch(
'/api/tickets/$id',
data: {'id': id, 'status': newStatus},
options: Options(
headers: {'Content-Type': 'application/merge-patch+json'},
),
);
if (!mounted) return;
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text('Ticket #$id marked as ${_labelFor(newStatus)}')),
);
_loadTickets();
} catch (e) {
if (!mounted) return;
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text('Could not update ticket #$id')),
);
}
}

String _labelFor(String status) {
switch (status) {
case 'OPEN':
return 'PENDING';
case 'IN_PROGRESS':
return 'IN PROGRESS';
case 'RESOLVED':
return 'RESOLVED';
default:
return status.replaceAll('_', ' ');
}
}

List<Map<String, dynamic>> get _filteredTickets {
if (_selectedFilter == 'ALL') return _tickets;
return _tickets
.where((t) => (t['status']?.toString() ?? 'OPEN') == _selectedFilter)
.toList();
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: TicketDashboardStyles.background,
appBar: AppBar(
backgroundColor: TicketDashboardStyles.appBar,
foregroundColor: Colors.white,
elevation: 0,
automaticallyImplyLeading: false,
title: const Text(
'President Dashboard',
style: TicketDashboardStyles.appTitle,
),
actions: [
IconButton(
tooltip: 'Switch to Citizen View',
icon: const Icon(Icons.swap_horiz_rounded),
onPressed: () {
Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) => const TicketDashboardPage(),
),
);
},
),
IconButton(
tooltip: 'My Profile',
icon: const Icon(Icons.person_outline_rounded),
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(builder: (_) => const UserProfilePage()),
);
},
),
],
),
body: Column(
children: [
SingleChildScrollView(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
child: Row(
children: ['ALL', 'OPEN', 'IN_PROGRESS', 'RESOLVED'].map((status) {
final selected = _selectedFilter == status;
return Padding(
padding: const EdgeInsets.only(right: 8),
child: ChoiceChip(
label: Text(_labelFor(status)),
selected: selected,
onSelected: (_) => setState(() => _selectedFilter = status),
),
);
}).toList(),
),
),
Expanded(
child: _isLoading
? const Center(child: CircularProgressIndicator())
: _error != null
? Center(
child: Text(
_error!,
style: const TextStyle(color: Colors.white70),
),
)
: RefreshIndicator(
onRefresh: _loadTickets,
child: ListView.builder(
padding: const EdgeInsets.all(14),
itemCount: _filteredTickets.length,
itemBuilder: (context, index) {
final ticket = _filteredTickets[index];
final id = ticket['id'] as int;
final status =
ticket['status']?.toString() ?? 'OPEN';
final reporter =
(ticket['reportedBy'] as Map?)?['login'] ??
'Citizen';
final description = ticket['description'] ??
ticket['title'] ??
'No description';

return Container(
margin: const EdgeInsets.only(bottom: 12),
padding: const EdgeInsets.all(14),
decoration:
TicketDashboardStyles.cardDecoration(),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Text(
'Ticket #$id  •  @$reporter',
style: TicketDashboardStyles
.ticketNumber,
),
const Spacer(),
Container(
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 4,
),
decoration: TicketDashboardStyles
.statusDecoration(status),
child: Text(
_labelFor(status),
style: TicketDashboardStyles
.statusTextStyle(status),
),
),
],
),
const SizedBox(height: 8),
Text(
description.toString(),
style: TicketDashboardStyles.description,
),
const SizedBox(height: 12),
Wrap(
spacing: 8,
runSpacing: 8,
alignment: WrapAlignment.end,
children: [
_statusButton(
label: 'Pending',
targetStatus: 'OPEN',
currentStatus: status,
onPressed: () =>
_updateTicketStatus(id, 'OPEN'),
),
_statusButton(
label: 'In Progress',
targetStatus: 'IN_PROGRESS',
currentStatus: status,
onPressed: () => _updateTicketStatus(
id, 'IN_PROGRESS'),
),
_statusButton(
label: 'Resolved',
targetStatus: 'RESOLVED',
currentStatus: status,
onPressed: () =>
_updateTicketStatus(id, 'RESOLVED'),
),
],
),
],
),
);
},
),
),
),
],
),
);
}

Widget _statusButton({
required String label,
required String targetStatus,
required String currentStatus,
required VoidCallback onPressed,
}) {
final isActive = currentStatus == targetStatus;
return isActive
    ? ElevatedButton(
  onPressed: null,
  child: Text(label),
)
    : OutlinedButton(
  onPressed: onPressed,
  child: Text(label),
);
}
}