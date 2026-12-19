import 'package:flutter/material.dart';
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
  String? _error;

  @override
  void initState() {
    super.initState();
    if (!CurrentUser.instance.isLoaded) {
      _fetchAccount();
    }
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
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Could not load profile details.');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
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

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 16),
                CircleAvatar(
                  radius: 46,
                  backgroundColor: TicketDashboardStyles.primary,
                  backgroundImage:
                  user.hasImage ? NetworkImage(user.imageUrl!) : null,
                  child: user.hasImage
                      ? null
                      : Text(
                    user.initial,
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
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
                  decoration: TicketDashboardStyles.cardDecoration(),
                  child: Column(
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
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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
