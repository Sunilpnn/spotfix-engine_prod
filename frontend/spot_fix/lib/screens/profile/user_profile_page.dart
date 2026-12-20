import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:openapi/openapi.dart';
import 'package:spot_fix/screens/auth/login_page.dart';
import 'package:spot_fix/screens/home/ticket_dashboard_styles.dart';
import 'package:spot_fix/services/api_client.dart';
import 'package:spot_fix/services/current_user.dart';
import 'package:spot_fix/services/token_storage.dart';

class UserProfilePage extends StatefulWidget {

  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
bool _isLoading = false;
bool _isEditing = false;
bool _isSaving = false;
String? _error;

final _firstNameController = TextEditingController();
final _lastNameController = TextEditingController();
final _picker = ImagePicker();

XFile? _pickedAvatar;
Uint8List? _pickedAvatarBytes;

@override
void initState() {
super.initState();
if (!CurrentUser.instance.isLoaded) {
_fetchAccount();
} else {
_syncControllers();
}
}

@override
void dispose() {
_firstNameController.dispose();
_lastNameController.dispose();
super.dispose();
}

void _syncControllers() {
final user = CurrentUser.instance.profile;
if (user == null) return;
_firstNameController.text = user.firstName ?? '';
_lastNameController.text = user.lastName ?? '';
_pickedAvatar = null;
_pickedAvatarBytes = null;
}

String? _resolveImageUrl(String? rawUrl) {
if (rawUrl == null || rawUrl.trim().isEmpty) return null;
if (rawUrl.startsWith('http://') || rawUrl.startsWith('https://')) {
return rawUrl;
}
const baseUrl = String.fromEnvironment(
'API_BASE_URL',
defaultValue: 'http://localhost:8081',
);
return '$baseUrl${rawUrl.startsWith('/') ? rawUrl : '/$rawUrl'}';
}

Future<void> _pickAvatar() async {
final file = await _picker.pickImage(
source: ImageSource.gallery,
maxWidth: 512,
imageQuality: 85,
);
if (file == null) return;
final bytes = await file.readAsBytes();
setState(() {
_pickedAvatar = file;
_pickedAvatarBytes = bytes;
});
}

Future<void> _fetchAccount() async {
setState(() {
_isLoading = true;
_error = null;
});
try {
final response =
await ApiClient.instance.openapi.getAccountResourceApi().getAccount();
final dto = response.data;
if (dto != null) {
CurrentUser.instance.set(UserProfile.fromAccount(dto));
_syncControllers();
}
} catch (e) {
if (mounted) {
setState(() => _error = 'Could not load profile details.');
}
} finally {
if (mounted) setState(() => _isLoading = false);
}
}

Future<void> _saveProfile() async {
final current = CurrentUser.instance.profile;
if (current == null) return;

final firstName = _firstNameController.text.trim();
final lastName = _lastNameController.text.trim();

if (firstName.isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text('First name cannot be empty.')),
);
return;
}

setState(() => _isSaving = true);
try {
String? imageUrl = current.imageUrl;

// 1. Upload new avatar if user picked one
if (_pickedAvatar != null && _pickedAvatarBytes != null) {
  final formData = FormData.fromMap({
    'file': MultipartFile.fromBytes(
      _pickedAvatarBytes!,
      filename: _pickedAvatar!.name,
    ),
  });
  final uploadResp = await ApiClient.instance.dio.post(
    '/api/account/avatar',
    data: formData,
  );
  final body = uploadResp.data;
  if (body is Map && body['imageUrl'] != null) {
    imageUrl = body['imageUrl']?.toString();
  }
}

// 2. Save firstName, lastName, and imageUrl via POST /api/account
final updatedDto = AdminUserDTO(
(b) => b
..login = current.login
..firstName = firstName
..lastName = lastName
..email = current.email
..imageUrl = imageUrl
..langKey = 'en',
);

await ApiClient.instance.openapi
.getAccountResourceApi()
.saveAccount(adminUserDTO: updatedDto);

await _fetchAccount();

if (!mounted) return;
setState(() => _isEditing = false);
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text('Profile updated successfully!')),
);
} catch (e) {
if (!mounted) return;
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text('Failed to update profile: $e')),
);
} finally {
if (mounted) setState(() => _isSaving = false);
}
}

Future<void> _logout() async {
await TokenStorage().clear();
CurrentUser.instance.clear();
if (!mounted) return;
Navigator.of(context).pushAndRemoveUntil(
MaterialPageRoute(builder: (_) => const LoginPage()),
(route) => false,
);
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: TicketDashboardStyles.background,
appBar: AppBar(
backgroundColor: TicketDashboardStyles.appBar,
foregroundColor: Colors.white,
elevation: 0,
title: const Text('My Profile', style: TicketDashboardStyles.appTitle),
actions: [
if (!_isLoading && CurrentUser.instance.isLoaded)
IconButton(
tooltip: _isEditing ? 'Cancel' : 'Edit Profile',
icon: Icon(_isEditing ? Icons.close : Icons.edit_outlined),
onPressed: _isSaving
? null
: () {
setState(() {
if (_isEditing) _syncControllers();
_isEditing = !_isEditing;
});
},
),
],
),
body: ListenableBuilder(
listenable: CurrentUser.instance,
builder: (context, _) {
if (_isLoading) {
return const Center(child: CircularProgressIndicator());
}

final user = CurrentUser.instance.profile;
if (user == null) {
return Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Text(
_error ?? 'No user logged in.',
style: const TextStyle(color: Colors.white70),
),
const SizedBox(height: 12),
ElevatedButton(
onPressed: _fetchAccount,
child: const Text('Retry'),
),
],
),
);
}

final resolvedUrl = _resolveImageUrl(user.imageUrl);
ImageProvider? avatarProvider;
if (_pickedAvatarBytes != null) {
avatarProvider = MemoryImage(_pickedAvatarBytes!);
} else if (resolvedUrl != null) {
avatarProvider = NetworkImage(resolvedUrl);
}

return SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
children: [
const SizedBox(height: 16),
Stack(
children: [
CircleAvatar(
radius: 48,
backgroundColor: TicketDashboardStyles.primary,
backgroundImage: avatarProvider,
child: avatarProvider == null
? Text(
user.initial,
style: const TextStyle(
fontSize: 34,
fontWeight: FontWeight.bold,
color: Colors.white,
),
)
: null,
),
if (_isEditing)
Positioned(
right: 0,
bottom: 0,
child: GestureDetector(
onTap: _isSaving ? null : _pickAvatar,
child: CircleAvatar(
radius: 16,
backgroundColor: Colors.white,
child: Icon(
Icons.camera_alt,
size: 18,
color: TicketDashboardStyles.background,
),
),
),
),
],
),
const SizedBox(height: 16),
Text(
user.displayName,
style: const TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
color: Colors.white,
),
),
const SizedBox(height: 4),
Text(
'@${user.login}',
style: const TextStyle(fontSize: 14, color: Colors.white60),
),
const SizedBox(height: 24),
Container(
padding:
_isEditing ? const EdgeInsets.all(16) : EdgeInsets.zero,
decoration: TicketDashboardStyles.cardDecoration(),
child: _isEditing
? Column(
children: [
_editField(
controller: _firstNameController,
label: 'First Name',
icon: Icons.person_outline,
),
  const SizedBox(height: 14),
  _editField(
    controller: _lastNameController,
    label: 'Last Name',
    icon: Icons.person_outline,
  ),
  const SizedBox(height: 14),
  _readOnlyField(
    label: 'Email (Managed by Google)',
    value: user.email ?? 'Not provided',
    icon: Icons.lock_outline,
  ),
  const SizedBox(height: 18),
  SizedBox(
    width: double.infinity,
    height: 46,
    child: ElevatedButton.icon(
      onPressed: _isSaving ? null : _saveProfile,
      icon: _isSaving
          ? const SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2,
        ),
      )
          : const Icon(Icons.check),
      label: Text(
        _isSaving ? 'Saving...' : 'Save Changes',
      ),
    ),
  ),
],
)
    : Column(
  children: [
    _infoTile(
      icon: Icons.person_outline,
      label: 'Full Name',
      value: user.displayName,
    ),
    const Divider(color: Colors.white12, height: 1),
    _infoTile(
      icon: Icons.email_outlined,
      label: 'Email',
      value: user.email ?? 'Not provided',
    ),
    const Divider(color: Colors.white12, height: 1),
    _infoTile(
      icon: Icons.badge_outlined,
      label: 'Username',
      value: user.login,
    ),
  ],
),
),
  const SizedBox(height: 32),
  SizedBox(
    width: double.infinity,
    height: 48,
    child: ElevatedButton.icon(
      onPressed: _logout,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      icon: const Icon(Icons.logout),
      label: const Text(
        'Logout',
        style:
        TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
  ),
],
),
);
},
),
);
}
Widget _editField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
}) {
  return TextField(
    controller: controller,
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white60),
      prefixIcon: Icon(icon, color: Colors.white70),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: TicketDashboardStyles.primary),
      ),
    ),
  );
}
Widget _readOnlyField({
  required String label,
  required String value,
  required IconData icon,
}) {
  return TextFormField(
    initialValue: value,
    readOnly: true,
    style: const TextStyle(color: Colors.white54),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white38),
      prefixIcon: Icon(icon, color: Colors.white38),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.white12),
      ),
    ),
  );
}
Widget _infoTile({
  required IconData icon,
  required String label,
  required String value,
}) {
  return ListTile(
    leading: Icon(icon, color: Colors.white70),
    title: Text(
      label,
      style: const TextStyle(color: Colors.white54, fontSize: 12),
    ),
    subtitle: Text(
      value,
      style: const TextStyle(color: Colors.white, fontSize: 15),
    ),
  );
}
}