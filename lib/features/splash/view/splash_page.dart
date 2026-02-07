import 'package:flutter/material.dart';
import 'package:shivswarajya_marketplace/features/auth/view/login_page.dart';
import 'package:shivswarajya_marketplace/core/widgets/rajmudra_loader.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Loader handles animation. We navigate when it's logically done or after a delay.
    // However, RajmudraLoader with repeat=false calls onComplete.
  }

  void _navigateToLogin() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF5722), // Primary Orange
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RajmudraLoader(
              repeat: false,
              onComplete: () {
                Future.delayed(const Duration(seconds: 1), () {
                  if (mounted) {
                    _navigateToLogin();
                  }
                });
              },
            ),
            const SizedBox(height: 32),
            const Text(
              'SHIVSWARAJYA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'MARATHI MARKETPLACE',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
