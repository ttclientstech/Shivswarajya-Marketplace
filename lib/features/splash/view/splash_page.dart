import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/auth/view/login_page.dart';
import 'package:shivswarajya_marketplace/features/dashboard/view/dashboard_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
  }

  void _navigate() {
    final authRepo = context.read<AuthRepository>();
    if (authRepo.token != null) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const DashboardPage()),
      );
    } else {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF5722), // Primary Orange
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/shivswarajya_logo.png',
              width: 200,
              height: 200,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error, color: Colors.white, size: 50);
              },
            ),
            const SizedBox(height: 32),
            Builder(
              builder: (context) {
                Future.delayed(const Duration(seconds: 2), () {
                  if (context.mounted) {
                    _navigate();
                  }
                });
                return const SizedBox.shrink();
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
