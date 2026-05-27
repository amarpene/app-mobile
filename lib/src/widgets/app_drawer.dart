import 'package:flutter/material.dart';
import '../screens/cart_screen.dart';
import '../screens/home_screen.dart';
import '../screens/profile_screen.dart';

class AppDrawer extends StatelessWidget {
  final String selectedRoute;

  const AppDrawer({
    super.key,
    required this.selectedRoute,
  });

  void _navigate(BuildContext context, String routeName) {
    if (routeName != selectedRoute) {
      Navigator.of(context).pushReplacementNamed(routeName);
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF0F4C81)),
              child: Text(
                'E-Shop Pro',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.storefront),
              title: const Text('Boutique'),
              selected: selectedRoute == HomeScreen.routeName,
              onTap: () => _navigate(context, HomeScreen.routeName),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Panier'),
              selected: selectedRoute == CartScreen.routeName,
              onTap: () => _navigate(context, CartScreen.routeName),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profil'),
              selected: selectedRoute == ProfileScreen.routeName,
              onTap: () => _navigate(context, ProfileScreen.routeName),
            ),
          ],
        ),
      ),
    );
  }
}
