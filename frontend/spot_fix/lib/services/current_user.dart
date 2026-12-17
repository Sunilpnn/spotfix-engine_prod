import 'package:flutter/foundation.dart';
import 'package:openapi/openapi.dart';

/// Details of the logged-in user, as shown in the UI.
class UserProfile {
  const UserProfile({
    required this.login,
    this.firstName,
    this.lastName,
    this.email,
    this.imageUrl,
    this.authorities = const [],
  });

  final String login;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? imageUrl;
  final List<String> authorities;

  /// Built from the backend's GET /api/account response.
  factory UserProfile.fromAccount(AdminUserDTO dto) {
    return UserProfile(
      login: dto.login,
      firstName: dto.firstName,
      lastName: dto.lastName,
      email: dto.email,
      imageUrl: dto.imageUrl,
      authorities: dto.authorities?.toList() ?? const [],
    );
  }

  bool get isPanchayatPresident =>
      authorities.contains('ROLE_PANCHAYAT_PRESIDENT');

  /// First name + last name, then email, then login.
  String get displayName {
    final fullName =
    [firstName, lastName].where((s) => s != null && s.trim().isNotEmpty).join(' ').trim();
    if (fullName.isNotEmpty) return fullName;
    if (email != null && email!.trim().isNotEmpty) return email!.trim();
    return login;
  }

  /// First letter of the display name, used when there is no picture.
  String get initial => displayName.isEmpty ? '?' : displayName[0].toUpperCase();

  bool get hasImage => imageUrl != null && imageUrl!.trim().isNotEmpty;
}

/// One shared place to read the logged-in user from any screen.
///
///   CurrentUser.instance.set(profile);     // after login
///   CurrentUser.instance.profile           // read anywhere
///   CurrentUser.instance.clear();          // on logout
///
/// It is a [ChangeNotifier], so widgets can rebuild automatically with
/// ListenableBuilder(listenable: CurrentUser.instance, builder: ...).
class CurrentUser extends ChangeNotifier {
  CurrentUser._();

  static final CurrentUser instance = CurrentUser._();

  UserProfile? _profile;

  UserProfile? get profile => _profile;

  bool get isLoaded => _profile != null;

  void set(UserProfile profile) {
    _profile = profile;
    notifyListeners();
  }

  void clear() {
    _profile = null;
    notifyListeners();
  }
}