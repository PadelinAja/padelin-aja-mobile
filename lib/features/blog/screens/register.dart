import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // --- Web palette ---
  static const Color _bg = Color(0xFFF9F6F6); // --white
  static const Color _purple = Color(0xFF58239F);
  static const Color _yellow = Color(0xFFFFEC58);
  static const Color _text = Color(0xFF000000);
  static const Color _muted = Color(0xFF6B7280);
  static const Color _border = Color(0xFFE5E7EB);
  static const Color _ring = Color(0xFFE6E0F4);

  final _username = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _obscure = true;
  String? _errorText;

  // Focus for ring effect
  final FocusNode _fUser = FocusNode();
  final FocusNode _fEmail = FocusNode();
  final FocusNode _fPass = FocusNode();

  @override
  void dispose() {
    _username.dispose();
    _email.dispose();
    _password.dispose();
    _fUser.dispose();
    _fEmail.dispose();
    _fPass.dispose();
    super.dispose();
  }

  Widget _logo() {
    // Put your logo at: assets/image/PadelinAja Logo.png
    // If you haven’t set assets yet, this will show a fallback icon.
    return SizedBox(
      width: 52,
      height: 52,
      child: Image.asset(
        'assets/image/PadelinAja Logo.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Icon(Icons.sports_tennis, size: 42),
      ),
    );
  }

  Widget _heroImage() {
    // Put your hero image at: assets/image/register.png
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Image.asset(
        'assets/image/register.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const SizedBox(),
      ),
    );
  }

  // “Input pill” wrapper like your HTML .input
  Widget _inputPill({
    required FocusNode focusNode,
    required Widget child,
  }) {
    final bool focused = focusNode.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: focused ? _purple : _border),
        boxShadow: focused
            ? [
                BoxShadow(
                  color: _ring.withOpacity(0.9),
                  blurRadius: 0,
                  spreadRadius: 4,
                )
              ]
            : [],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: child,
    );
  }

  InputDecoration _fieldDecoration({required String hint}) {
    // Remove default borders, we draw border on the pill container.
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _muted),
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      isDense: true,
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 13,
          color: _muted,
        ),
      ),
    );
  }

  Widget _errorBox() {
    if (_errorText == null) return const SizedBox(height: 0);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFEE4E2),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFECDCA)),
      ),
      child: Text(
        _errorText!,
        style: const TextStyle(
          color: Color(0xFFB42318),
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _card(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 580),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000), // ~ rgba(0,0,0,.08)
              blurRadius: 30,
              offset: Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(36, 40, 36, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header (logo + title + sub)
            _logo(),
            const SizedBox(height: 8),
            const Text(
              "Welcome to the Community!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _text,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                const Text(
                  "Already have an account? ",
                  style: TextStyle(color: _muted, fontSize: 15),
                ),
                GestureDetector(
                  onTap: () {
                    // If you have a LoginScreen route, go there.
                    // If register was opened from login, this pop is enough.
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Log in",
                    style: TextStyle(
                      color: _purple,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Form
            _errorBox(),

            Align(alignment: Alignment.centerLeft, child: _label("Username")),
            Focus(
              focusNode: _fUser,
              child: _inputPill(
                focusNode: _fUser,
                child: TextField(
                  controller: _username,
                  textInputAction: TextInputAction.next,
                  decoration: _fieldDecoration(hint: "Enter username"),
                  style: const TextStyle(color: _text, fontSize: 15),
                  onChanged: (_) => setState(() => _errorText = null),
                ),
              ),
            ),

            const SizedBox(height: 14),

            Align(alignment: Alignment.centerLeft, child: _label("Email")),
            Focus(
              focusNode: _fEmail,
              child: _inputPill(
                focusNode: _fEmail,
                child: TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: _fieldDecoration(hint: "Enter your email"),
                  style: const TextStyle(color: _text, fontSize: 15),
                  onChanged: (_) => setState(() => _errorText = null),
                ),
              ),
            ),

            Align(alignment: Alignment.centerLeft, child: _label("Password")),
            Focus(
              focusNode: _fPass,
              child: _inputPill(
                focusNode: _fPass,
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _password,
                        obscureText: _obscure,
                        textInputAction: TextInputAction.done,
                        decoration: _fieldDecoration(hint: "••••••••"),
                        style: const TextStyle(color: _text, fontSize: 15),
                        onChanged: (_) => setState(() => _errorText = null),
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _obscure = !_obscure),
                      child: Text(
                        _obscure ? "Show" : "Hide",
                        style: const TextStyle(
                          color: _muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (_username.text.trim().isEmpty ||
                      _email.text.trim().isEmpty ||
                      _password.text.isEmpty) {
                    setState(() => _errorText = "All fields required.");
                    return;
                  }

                  setState(() => _errorText = null);
                  final auth = AuthService.instance();
                  final ok = await auth.register(_username.text.trim(), _email.text.trim(), _password.text);
                  if (ok) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registered and logged in')));
                    Navigator.popUntil(context, (route) => route.isFirst);
                  } else {
                    setState(() => _errorText = 'Registration failed');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _purple,
                  foregroundColor: _yellow,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
                child: const Text("Create an account"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide = constraints.maxWidth >= 960; // match your web breakpoint
          return Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
                child: wide
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Left: card (like web panel)
                          Flexible(
                            flex: 1,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: _card(context),
                            ),
                          ),
                          const SizedBox(width: 24),
                          // Right: hero image
                          Flexible(
                            flex: 1,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: _heroImage(),
                            ),
                          ),
                        ],
                      )
                    : _card(context),
              ),
            ),
          );
        },
      ),
    );
  }
}