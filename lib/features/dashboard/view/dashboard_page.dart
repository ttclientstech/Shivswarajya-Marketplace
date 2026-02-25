import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/features/home/view/home_page.dart';
import 'package:shivswarajya_marketplace/features/categories/view/categories_page.dart';
import 'package:shivswarajya_marketplace/features/cart/view/cart_page.dart';
import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart';
import 'package:shivswarajya_marketplace/features/profile/view/profile_page.dart';
import 'package:shivswarajya_marketplace/core/localization/app_localizations.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_bloc.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  Future<bool> _onWillPop() async {
    final isFirstRouteInCurrentTab = !await _navigatorKeys[_currentIndex]
        .currentState!
        .maybePop();
    if (isFirstRouteInCurrentTab) {
      if (_currentIndex != 0) {
        setState(() {
          _currentIndex = 0;
        });
        return false;
      }
    }
    // Let system handle back button if we're on the first route
    return isFirstRouteInCurrentTab;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, profileState) {
        final loc = AppLocalizations.of(profileState.language);

        return WillPopScope(
          onWillPop: _onWillPop,
          child: Scaffold(
            body: IndexedStack(
              index: _currentIndex,
              children: [
                _buildNavigator(0, const HomePage()),
                _buildNavigator(1, const CategoriesPage()),
                _buildNavigator(2, const CartPage()),
                _buildNavigator(3, const ProfilePage()),
              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                if (index == _currentIndex) {
                  _navigatorKeys[index].currentState?.popUntil(
                    (route) => route.isFirst,
                  );
                } else {
                  setState(() {
                    _currentIndex = index;
                  });
                }
              },
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppTheme.primaryColor,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home),
                  label: loc.home,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.grid_view_outlined),
                  activeIcon: Icon(Icons.grid_view),
                  label: loc.categories,
                ),
                BottomNavigationBarItem(
                  icon: BlocBuilder<CartBloc, CartState>(
                    builder: (context, state) {
                      return Badge(
                        isLabelVisible: state.items.isNotEmpty,
                        label: Text('${state.items.length}'),
                        backgroundColor: Colors.orange,
                        child: const Icon(Icons.shopping_cart_outlined),
                      );
                    },
                  ),
                  activeIcon: BlocBuilder<CartBloc, CartState>(
                    builder: (context, state) {
                      return Badge(
                        isLabelVisible: state.items.isNotEmpty,
                        label: Text('${state.items.length}'),
                        backgroundColor: Colors.orange,
                        child: const Icon(Icons.shopping_cart),
                      );
                    },
                  ),
                  label: loc.cart,
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: loc.profile,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavigator(int index, Widget child) {
    return Navigator(
      key: _navigatorKeys[index],
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(builder: (context) => child);
      },
    );
  }
}
