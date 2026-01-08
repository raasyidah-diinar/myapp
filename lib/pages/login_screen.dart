import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              Center(
                child: Image.asset(
                  'assets/images/halamanutama.jpg',
                  height: 230,
                ),
              ),
              const SizedBox(height: 30),

              Text(
                "Let's Get Started",
                style: GoogleFonts.poppins(
                  fontSize: 33,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 50),

              SocialButton(
                icon: Icons.facebook,
                text: 'Continue With Facebook',
                color: Colors.blue.shade800,
                textColor: Colors.black,
                backgroundColor: Colors.white,
                borderWidth: 2.0,
              ),
              const SizedBox(height: 20),

              SocialButton(
                iconAsset: 'assets/icons/Google.png',
                text: 'Continue With Google',
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 20),

              SocialButton(
                iconAsset: 'assets/icons/Apple Inc.png',
                text: 'Continue With Apple',
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 25),

              Text(
                "Or",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 25),

              // Tombol Sign in with password (transisi elegan)
              SizedBox(
                width: double.infinity,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).push(PageRouteBuilder(
                      transitionDuration: const Duration(milliseconds: 700),
                      reverseTransitionDuration:
                          const Duration(milliseconds: 500),
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          const SignupScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        final slideAnimation = Tween(
                                begin: const Offset(0, 0.2), end: Offset.zero)
                            .animate(CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ));
                        final fadeAnimation = CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeInOut,
                        );
                        return FadeTransition(
                          opacity: fadeAnimation,
                          child: SlideTransition(
                            position: slideAnimation,
                            child: child,
                          ),
                        );
                      },
                    ));
                  },
                  borderRadius: BorderRadius.circular(40),
                  splashColor: Colors.black12,
                  child: Ink(
                    height: 58,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFC107), Color(0xFFFFD54F)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          offset: const Offset(0, 4),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        "Sign in with password",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                          letterSpacing: 0.5,
                        ),
                      ),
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
}

// 🔹 Widget Tombol Sosial Media
class SocialButton extends StatelessWidget {
  final IconData? icon;
  final String? iconAsset;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final Color? color;
  final double borderWidth;
  final double height;

  const SocialButton({
    super.key,
    this.icon,
    this.iconAsset,
    required this.text,
    this.backgroundColor = Colors.white,
    this.textColor = Colors.black,
    this.color,
    this.borderWidth = 1.3,
    this.height = 55,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(
          color: Colors.grey.shade400,
          width: borderWidth,
        ),
        borderRadius: BorderRadius.circular(35),
      ),
      child: TextButton.icon(
        onPressed: () {},
        icon: iconAsset != null
            ? Image.asset(
                iconAsset!,
                height: 24,
              )
            : Icon(icon, color: color ?? Colors.black, size: 22),
        label: Text(
          text,
          style: GoogleFonts.poppins(
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
