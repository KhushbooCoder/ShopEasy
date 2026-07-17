import 'package:ecommerce_project/view/favorite/empty_favorite_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controller/cart_controller.dart';
import '../../provider/bottom_nav_provider.dart';
import '../../provider/cart_provider.dart';
import '../cart/cart_screen.dart';
import '../favorite/favorite_screen.dart';
import '../profile/profile_screen.dart';
import 'dashboard_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
       DashboardScreen(),
      CartScreen(),
       FavoriteScreen(),
       ProfileScreen(),
    ];
    return Consumer<BottomNavProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: IndexedStack(
            index: provider.currentIndex,
            children: pages,
          ),

          // bottomNavigationBar: BottomNavigationBar(
          //   currentIndex: provider.currentIndex,
          //   type: BottomNavigationBarType.fixed,
          //   selectedItemColor: Colors.orange,
          //   unselectedItemColor: Colors.grey,
          //   onTap: (index) {
          //     provider.changeIndex(index);
          //   },
          //
          //   items: const [
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.home_outlined),
          //       activeIcon: Icon(Icons.home),
          //       label: "Home",
          //     ),
          //
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.shopping_cart_outlined),
          //       activeIcon: Icon(Icons.shopping_cart),
          //       label: "Cart",
          //     ),
          //
          //
          //
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.favorite_border),
          //       activeIcon: Icon(Icons.favorite),
          //       label: "Favorite",
          //     ),
          //
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.person_outline),
          //       activeIcon: Icon(Icons.person),
          //       label: "Profile",
          //     ),
          //
          //   ],
          //
          // ),

          bottomNavigationBar: Consumer<CartProvider>(
            builder: (context, cartProvider, child) {
              return BottomNavigationBar(
                currentIndex: provider.currentIndex,
                type: BottomNavigationBarType.fixed,
                selectedItemColor: Colors.orange,
                unselectedItemColor: Colors.grey,

                onTap: (index) {
                  provider.changeIndex(index);
                },

                items: [
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined),
                    activeIcon: Icon(Icons.home),
                    label: "Home",
                  ),

                  BottomNavigationBarItem(
                    icon: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.shopping_cart_outlined),

                        if (CartController.cartItems.isNotEmpty)
                          Positioned(
                            right: -6,
                            top: -6,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                CartController.cartItems.length.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    activeIcon: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.shopping_cart),

                        if (CartController.cartItems.isNotEmpty)
                          Positioned(
                            right: -6,
                            top: -6,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                CartController.cartItems.length.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    label: "Cart",
                  ),

                  const BottomNavigationBarItem(
                    icon: Icon(Icons.favorite_border),
                    activeIcon: Icon(Icons.favorite),
                    label: "Favorite",
                  ),

                  const BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline),
                    activeIcon: Icon(Icons.person),
                    label: "Profile",
                  ),
                ],
              );
            },
          ),

        );
      },

    );

  }

}