
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:spot_fix/screens/home/ticket_dashboard_page.dart';
import 'package:spot_fix/screens/auth/register_page.dart';
import 'package:spot_fix/services/google_auth_service.dart';
import 'package:spot_fix/services/api_client.dart';
import 'package:spot_fix/services/current_user.dart';
import 'package:openapi/openapi.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:spot_fix/services/token_storage.dart';
import 'package:spot_fix/screens/president/president_dashboard_page.dart';
import 'package:spot_fix/widgets/google_button_stub.dart'
if (dart.library.js_interop) 'package:spot_fix/widgets/google_button_web.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
//google authebtication
  late GoogleAuthService googleAuthService;
  bool isGoogleInitialized = false;
  StreamSubscription<String>? _tokenSub;
  bool _isSigningIn = false;
  final TokenStorage _tokenStorage = TokenStorage();
  @override
  void initState() {
    super.initState();

    googleAuthService = GoogleAuthService();
    initializeGoogle();

    //It prints whether each token exists
    Future.wait([
      _tokenStorage.readAccessToken(),
      _tokenStorage.readRefreshToken(),
    ]).then((t) {
      debugPrint('Stored -> access: ${t[0] != null}, refresh: ${t[1] != null}');
    }).catchError((e) {
      debugPrint('Token read failed: $e');
    });


  }

  //************helper method**************
  /// Loads the logged-in user's profile into the shared holder.
  /// Never throws: a failure here must not block login.
  Future<void> _loadCurrentUser() async {
    try {
      final response =
      await ApiClient.instance.openapi.getAccountResourceApi().getAccount();
      final dto = response.data;
      if (dto != null) {
        CurrentUser.instance.set(UserProfile.fromAccount(dto));
      }
    } catch (e) {
      CurrentUser.instance.clear();
      debugPrint('Could not load current user: $e');
    }
  }

  Future<void> initializeGoogle() async {
    try {
      debugPrint('Google initialization started');
      await googleAuthService.initialize();
      debugPrint('Google initialization successful');

      if (kIsWeb) { //Checks whether the application is running on a web platform.
        _tokenSub = googleAuthService.idTokenEvents.listen(_handleIdToken);
      }
      if (mounted) {
        setState(() {
          isGoogleInitialized = true;
        });
      }
    } catch (e,stackTrace) {
      debugPrint('Google initialization failed: $e');
      debugPrint('$stackTrace');
    }
  }
  // Controllers
  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  // Password visibility
  bool isPasswordVisible = false;

  @override
  void dispose() {
    _tokenSub?.cancel();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleIdToken(String idToken) async {
    if (!mounted || _isSigningIn) return;
    setState(() => _isSigningIn = true);
    const String apiBaseUrl =
    String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:8081');
    try {
      final api = Openapi(basePathOverride: apiBaseUrl);
      final response = await api.getAuthenticateControllerApi().authenticateWithGoogle(
        googleLoginVM: GoogleLoginVM(
              (b) => b..idToken = idToken,
        ),
      );


      final accessToken = response.data?.idToken;
      final refreshToken = response.data?.refreshToken;

      if (accessToken == null || refreshToken == null) {
        throw Exception('Access token or refresh token is missing');
      }

      await _tokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
      // Verify tokens after saving
      /*final savedAccessToken = await _tokenStorage.readAccessToken();
      final savedRefreshToken = await _tokenStorage.readRefreshToken();

      debugPrint('AFTER LOGIN - Access token stored: ${savedAccessToken != null}');
      debugPrint('AFTER LOGIN - Refresh token stored: ${savedRefreshToken != null}');*/


// Load the user BEFORE navigating, so the dashboard has the name ready.
      await _loadCurrentUser();
      if (!mounted) return;
      final isPresident =
          CurrentUser.instance.profile?.isPanchayatPresident ?? false;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => isPresident
              ? const PresidentDashboardPage()
              : const TicketDashboardPage(),
        ),
      );
      //debugPrint('APP JWT: $jwt'); // TEMPORARY, remove after testing
      /*ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Signed in. App JWT received.')),
      );*/
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sign-in failed. Please try again.')),
      );

      debugPrint('Backend login error: $e');
    } finally {
      if (mounted) setState(() => _isSigningIn = false);
    }
  }

  Future<void> _onGooglePressed() async {
    try {
      final idToken = await googleAuthService.getIdToken();
      if (idToken == null) return; // cancelled
      _handleIdToken(idToken);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Google Sign-In failed. Please try again.')),
      );
      debugPrint('Google Sign-In error: $e');
    }
  }

  // Login button action
  void loginUser() {

    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter email and password'),
        ),
      );
      return;
    }

    // Temporary navigation for UI testing
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const TicketDashboardPage(),
      ),
    );
  }

  // Common input decoration
  InputDecoration inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 14,
        color: Color(0xFF94A3B8),
      ),
      prefixIcon: Icon(
        icon,
        size: 20,
        color: const Color(0xFF64748B),
      ),
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      isDense: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFFCBD5E1),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFFCBD5E1),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFF2563EB),
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 18,
            ),

            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 480,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // APP ICON
                  const Center(
                    child: Icon(
                      Icons.location_city_rounded,
                      size: 52,
                      color: Color(0xFF2563EB),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // APP NAME
                  const Center(
                    child: Text(
                      'SpotFix',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // HEADING
                  const Text(
                    'Welcome Back!',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Login to continue to your account.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF64748B),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // EMAIL LABEL
                  const Text(
                    'Email Address',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: Color(0xFF334155),
                    ),
                  ),

                  const SizedBox(height: 7),

                  // EMAIL FIELD
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: inputDecoration(
                      hint: 'Enter your email',
                      icon: Icons.email_outlined,
                    ),
                  ),

                  const SizedBox(height: 17),

                  // PASSWORD LABEL
                  const Text(
                    'Password',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: Color(0xFF334155),
                    ),
                  ),

                  const SizedBox(height: 7),

                  // PASSWORD FIELD
                  TextField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible,
                    decoration: inputDecoration(
                      hint: 'Enter your password',
                      icon: Icons.lock_outline,
                      suffixIcon: IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 40,
                          minHeight: 40,
                        ),
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            isPasswordVisible =
                            !isPasswordVisible;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  // FORGOT PASSWORD
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 4,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize:
                        MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        // TODO: Forgot password page
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF2563EB),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // LOGIN BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: loginUser,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 17),

                  //CONTINUE WITH GOOGLE



// OR DIVIDER
                  const Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),

                  const SizedBox(height: 15),

// GOOGLE LOGIN BUTTON
                  if (kIsWeb)
                    Center(
                      child: isGoogleInitialized
                          ? renderGoogleButton()
                          : const SizedBox(height: 44),
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: OutlinedButton(
                        onPressed: isGoogleInitialized ? _onGooglePressed : null,


                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF1E293B),
                          side: const BorderSide(
                            color: Color(0xFFCBD5E1),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'G',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4285F4),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Continue with Google',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 15),



                  // REGISTER OPTION
                  Center(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 5,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize:
                        MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                            const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Don't have an account? Register",
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF2563EB),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}