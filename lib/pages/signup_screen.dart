import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_account_screen.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false;
  bool _isLoading = false;

  final _nameC = TextEditingController();
  final _emailC = TextEditingController();
  final _passwordC = TextEditingController();

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameC.dispose();
    _emailC.dispose();
    _passwordC.dispose();
    super.dispose();
  }

  // ================= SIGN UP (TANPA BACKEND) =================
  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // simulasi proses signup
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    _showMessage("Signup successful!", Colors.green);

Navigator.pushReplacement(
  context,
  _animatedPage(const HomeScreen()),
);

    setState(() => _isLoading = false);
  }

  // ================= SNACKBAR =================
  void _showMessage(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(backgroundColor: color, content: Text(msg)),
    );
  }

  // ================= ANIMATED ROUTE =================
  PageRouteBuilder _animatedPage(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 650),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.1, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Stack(
            children: [
              Positioned(
                top: -80,
                right: -60,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFF9C4),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _backButton(context),
                        const SizedBox(height: 25),

                        Center(
                          child: Image.asset(
                            'assets/images/signup.png',
                            height: 150,
                          ),
                        ),

                        const SizedBox(height: 30),

                        Text(
                          "Create your\nAccount",
                          style: GoogleFonts.poppins(
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Join us and start your journey!",
                          style: GoogleFonts.poppins(color: Colors.grey),
                        ),

                        const SizedBox(height: 30),

                        _inputField(
                          "Full Name",
                          Icons.person,
                          _nameC,
                          validator: (v) =>
                              v!.isEmpty ? "Name required" : null,
                        ),

                        _inputField(
                          "Email",
                          Icons.email,
                          _emailC,
                          validator: (v) =>
                              !v!.contains("@") ? "Invalid email" : null,
                        ),

                        _inputField(
                          "Password",
                          Icons.lock,
                          _passwordC,
                          obscureText: !_isPasswordVisible,
                          suffixIcon: IconButton(
                            icon: Icon(_isPasswordVisible
                                ? Icons.visibility_off
                                : Icons.visibility),
                            onPressed: () => setState(() =>
                                _isPasswordVisible = !_isPasswordVisible),
                          ),
                          validator: (v) =>
                              v!.length < 6 ? "Min 6 characters" : null,
                        ),

                        const SizedBox(height: 30),

                        _isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : _signupButton(),

                        const Spacer(),

                        _loginText(context),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= WIDGETS =================
  Widget _backButton(BuildContext context) => CircleAvatar(
        backgroundColor: const Color(0xFFF5F6F8),
        child: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacement(
            context,
            _animatedPage(const LoginScreen()),
          ),
        ),
      );

  Widget _signupButton() => SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: _signup,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFFC107),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(35),
            ),
          ),
          child: Text(
            "Sign up",
            style: GoogleFonts.poppins(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );

  Widget _loginText(BuildContext context) => Center(
        child: GestureDetector(
          onTap: () => Navigator.pushReplacement(
            context,
            _animatedPage(const LoginAccountScreen()),
          ),
          child: Text.rich(
            TextSpan(
              text: "Already have an account? ",
              style: GoogleFonts.poppins(color: Colors.grey),
              children: [
                TextSpan(
                  text: "Log in",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  Widget _inputField(
    String hint,
    IconData icon,
    TextEditingController controller, {
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: const Color(0xFFF5F6F8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
