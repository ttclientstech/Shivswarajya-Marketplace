import 'package:flutter/material.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Features'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Header Text
            const Text(
              'Why choose Marketly for your shopping needs?',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 32),

            // Feature Cards
            _buildFeatureCard(
              icon: Icons.bolt,
              title: 'Lightning Fast',
              description:
                  'Browse and checkout in seconds with our optimized mobile experience.',
              iconColor: const Color(0xFFD4A017), // Darker yellow/gold
              bgColor: const Color(0xFFFFFBE6), // Light yellow bg
            ),
            _buildFeatureCard(
              icon: Icons.local_shipping_outlined,
              title: 'Free Shipping',
              description:
                  'Enjoy free shipping on all orders over \$50 within the mainland.',
              iconColor: const Color(0xFF1976D2), // Blue
              bgColor: const Color(0xFFE3F2FD), // Light blue bg
            ),
            _buildFeatureCard(
              icon: Icons.credit_card,
              title: 'Easy Payments',
              description:
                  'Supports Apple Pay, Google Pay, and all major credit cards.',
              iconColor: const Color(0xFF388E3C), // Green
              bgColor: const Color(0xFFE8F5E9), // Light green bg
            ),
            _buildFeatureCard(
              icon: Icons.headset_mic_outlined,
              title: '24/7 Support',
              description:
                  'Our customer success team is here for you around the clock.',
              iconColor: const Color(0xFF7B1FA2), // Purple
              bgColor: const Color(0xFFF3E5F5), // Light purple bg
            ),
            _buildFeatureCard(
              icon: Icons.search,
              title: 'Smart Search',
              description:
                  'AI-powered search results that understand exactly what you need.',
              iconColor: const Color(0xFFD32F2F), // Red
              bgColor: const Color(0xFFFFEBEE), // Light red bg
            ),
            _buildFeatureCard(
              icon: Icons.sentiment_satisfied_alt,
              title: 'Hassle-Free Returns',
              description:
                  '30-day money-back guarantee if you are not satisfied with your purchase.',
              iconColor: const Color(0xFFE65100), // Orange
              bgColor: const Color(0xFFFFF3E0), // Light orange bg
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
