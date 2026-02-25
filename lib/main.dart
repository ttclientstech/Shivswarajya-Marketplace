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

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shivswarajya_marketplace/features/auth/bloc/login/login_bloc.dart';
import 'package:shivswarajya_marketplace/features/categories/bloc/category_bloc.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/cart/data/cart_repository.dart';
import 'package:shivswarajya_marketplace/features/categories/data/product_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  final authRepository = AuthRepository();
  await authRepository.loadToken();

  runApp(MyApp(authRepository: authRepository));
}

class MyApp extends StatefulWidget {
  final AuthRepository authRepository;
  const MyApp({super.key, required this.authRepository});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final CartRepository _cartRepository;

  @override
  void initState() {
    super.initState();
    ConnectionService().initialize();
    _cartRepository = CartRepository();
  }

  late final ProductRepository _productRepository = ProductRepository();

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: widget.authRepository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => CartBloc(
              cartRepository: _cartRepository,
              authRepository: widget.authRepository,
            )..add(LoadCart()),
          ),
          BlocProvider(
            create: (context) => OrderBloc(
              authRepository: widget.authRepository,
              productRepository: _productRepository,
            )..add(FetchOrders()),
          ),
          BlocProvider(create: (context) => PaymentBloc()),
          BlocProvider(
            create: (context) =>
                AddressBloc(authRepository: widget.authRepository)
                  ..add(const LoadAddresses()),
          ),
          BlocProvider(
            create: (context) =>
                ProfileBloc(authRepository: widget.authRepository),
          ),
          BlocProvider(
            create: (context) =>
                LoginBloc(authRepository: widget.authRepository),
          ),
          BlocProvider(
            create: (context) => CategoryBloc()..add(FetchCategories()),
          ),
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
      ),
    );
  }
}
