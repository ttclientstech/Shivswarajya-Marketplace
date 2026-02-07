import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/order_bloc.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/payment_bloc.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/address_bloc.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_bloc.dart';
import 'package:shivswarajya_marketplace/features/splash/view/splash_page.dart';
import 'package:shivswarajya_marketplace/core/services/connection_service.dart';
import 'package:shivswarajya_marketplace/core/view/no_internet_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    ConnectionService().initialize();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CartBloc()),
        BlocProvider(create: (context) => OrderBloc()),
        BlocProvider(create: (context) => PaymentBloc()),
        BlocProvider(create: (context) => AddressBloc()),
        BlocProvider(create: (context) => ProfileBloc()),
      ],
      child: MaterialApp(
        title: 'Shivswarajya Marketplace',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const SplashPage(),
        builder: (context, child) {
          return StreamBuilder<bool>(
            stream: ConnectionService().connectionChange,
            builder: (context, snapshot) {
              final hasConnection =
                  snapshot.data ?? ConnectionService().hasConnection;
              return Stack(
                children: [
                  if (child != null) child,
                  if (!hasConnection)
                    Positioned.fill(child: const NoInternetPage()),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
