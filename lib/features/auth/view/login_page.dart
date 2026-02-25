import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/core/widgets/custom_text_field.dart';
import 'package:shivswarajya_marketplace/features/auth/bloc/login/login_bloc.dart';
import 'package:shivswarajya_marketplace/features/dashboard/view/dashboard_page.dart';
import 'package:shivswarajya_marketplace/features/profile/view/profile_setup_page.dart';
import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoginView();
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginBloc, LoginState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.isOtpSent != current.isOtpSent,
        listener: (context, state) {
          if (state.status == LoginStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Authentication Failure'),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state.status == LoginStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Login Successful!'),
                backgroundColor: Colors.green,
              ),
            );
            context.read<CartBloc>().add(LoadCart());

            if (state.isProfileComplete) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const DashboardPage()),
              );
            } else {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) => ProfileSetupPage(token: state.token ?? ''),
                ),
              );
            }
          } else if (state.isOtpSent &&
              state.status == LoginStatus.initial &&
              // Use a check to prevent showing snackbar repeatedly if not needed,
              // but here checking if it just transitioned might be complex without 'previous'.
              // Simple check:
              true) {
            // Optional: Show "OTP Sent" message
            // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP Sent!')));
          }
        },
        builder: (context, state) {
          // We can clear snackbars if needed or handle UI changes
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  // Icon
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Title
                  Text(
                    'Welcome Back',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Enter your email to login',
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 40),

                  // Email Field
                  CustomTextField(
                    hintText: 'Email Address',
                    prefixIcon: Icons.mail_outline,
                    onChanged: (value) =>
                        context.read<LoginBloc>().add(LoginEmailChanged(value)),
                  ),
                  const SizedBox(height: 16),

                  // OTP Field (Visible only if OTP sent)
                  if (state.isOtpSent)
                    Column(
                      children: [
                        CustomTextField(
                          hintText: 'Enter OTP',
                          prefixIcon: Icons.lock_outline,
                          // isPassword: true, // OTP usually visible or obscure? let's keep visible for numbers
                          keyboardType: TextInputType.number,
                          onChanged: (value) => context.read<LoginBloc>().add(
                            LoginOtpChanged(value),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),

                  // Action Button
                  ElevatedButton(
                    onPressed: state.status == LoginStatus.loading
                        ? null
                        : () {
                            if (state.isOtpSent) {
                              context.read<LoginBloc>().add(LoginVerifyOtp());
                            } else {
                              context.read<LoginBloc>().add(LoginSendOtp());
                            }
                          },
                    child: state.status == LoginStatus.loading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                state.isOtpSent ? 'Verify & Login' : 'Send OTP',
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward_rounded, size: 20),
                            ],
                          ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
