import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/features/splash/view/splash_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/orders_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/payment_methods_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/shipping_addresses_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/contact_us_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/features_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/about_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/settings_page.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_bloc.dart';
import 'package:shivswarajya_marketplace/core/utils/app_strings.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart'
    as cart_bloc;
import 'package:shivswarajya_marketplace/features/profile/view/privacy_security_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(LoadProfile());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Header
            BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                return Center(
                  child: Column(
                    children: [
                      /*
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey[200],
                        foregroundImage: NetworkImage(state.avatarUrl),
                        child: const Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 16),
                      */
                      Text(
                        state.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        (state.email != 'user@example.com' &&
                                state.email.isNotEmpty)
                            ? state.email
                            : state.phone,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 32),

            const SizedBox(height: 32),

            // Menu Items - Wrapped in BlocBuilder for Localization
            BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                final lang = state.language ?? 'English';
                return Column(
                  children: [
                    _buildMenuItem(
                      context,
                      icon: Icons.inventory_2_outlined,
                      text: AppStrings.get('myOrders', lang),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const OrdersPage()),
                        );
                      },
                    ),
                    _buildMenuItem(
                      context,
                      icon: Icons.credit_card_outlined,
                      text: AppStrings.get('paymentMethods', lang),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PaymentMethodsPage(),
                          ),
                        );
                      },
                    ),
                    _buildMenuItem(
                      context,
                      icon: Icons.location_on_outlined,
                      text: AppStrings.get('shippingAddress', lang),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ShippingAddressesPage(),
                          ),
                        );
                      },
                    ),

                    _buildMenuItem(
                      context,
                      icon: Icons.settings_outlined,
                      text: AppStrings.get('settings', lang),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsPage(),
                          ),
                        );
                      },
                    ),
                    _buildMenuItem(
                      context,
                      icon: Icons.security_outlined,
                      text: AppStrings.get('privacySecurity', lang),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PrivacySecurityPage(),
                          ),
                        );
                      },
                    ),

                    // Removed Support Center
                    /*
                    _buildMenuItem(
                      context,
                      icon: Icons.help_outline,
                      text: AppStrings.get('supportCenter', lang),
                    ),
                    */
                    const SizedBox(height: 24),
                    // Info Section
                    _buildMenuItem(
                      context,
                      icon: Icons.info_outline,
                      text: AppStrings.get('about', lang),
                      iconColor: AppTheme.primaryColor,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AboutPage(),
                          ),
                        );
                      },
                    ),
                    // Removed Features
                    /*
                    _buildMenuItem(
                      context,
                      icon: Icons.bolt_outlined,
                      text: AppStrings.get('features', lang),
                      iconColor: AppTheme.primaryColor,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FeaturesPage(),
                          ),
                        );
                      },
                    ),
                    */
                    _buildMenuItem(
                      context,
                      icon: Icons.mail_outline,
                      text: AppStrings.get('contact', lang),
                      iconColor: AppTheme.primaryColor,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ContactUsPage(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 24),
                    // Logout
                    InkWell(
                      onTap: () async {
                        // 1. Clear Token from Storage
                        await context.read<AuthRepository>().clearToken();

                        // 2. Clear Cart State
                        if (context.mounted) {
                          context.read<cart_bloc.CartBloc>().add(
                            cart_bloc.ClearCart(),
                          );

                          // 3. Navigate to Splash Screen
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => const SplashPage(),
                            ),
                            (route) => false,
                          );
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0F0),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.logout, color: Colors.red),
                            const SizedBox(width: 16),
                            Text(
                              AppStrings.get('logout', lang),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String text,
    Color iconColor = Colors.black87,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          leading: Icon(icon, color: iconColor),
          title: Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
