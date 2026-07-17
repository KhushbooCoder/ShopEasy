import 'package:ecommerce_project/provider/bottom_nav_provider.dart';
import 'package:ecommerce_project/provider/cart_provider.dart';
import 'package:ecommerce_project/provider/dashboard_provider.dart';
import 'package:ecommerce_project/provider/favorite_provider.dart';
import 'package:ecommerce_project/provider/product_tab_provider.dart';
import 'package:ecommerce_project/provider/quantity_provider.dart';
import 'package:ecommerce_project/provider/search_provider.dart';
import 'package:ecommerce_project/view/dashboard/main_screen.dart';
import 'package:ecommerce_project/view/favorite/favorite_screen.dart';
import 'package:ecommerce_project/view/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controller/cart_controller.dart';
import 'controller/favorite_controller.dart';
import 'routes/app_routes.dart';
import 'utils/app_strings.dart';
import 'utils/app_theme.dart';

import 'view/auth/login_screen.dart';
import 'view/auth/register_screen.dart';
import 'view/cart/cart_screen.dart';
import 'view/dashboard/dashboard_screen.dart';
import 'view/product/product_detail_screen.dart';
import 'view/product/product_list_screen.dart';
import 'view/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CartController().loadCart();
  await FavoriteController.loadFavorites();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
        ChangeNotifierProvider(create: (_) => QuantityProvider()),
        ChangeNotifierProvider(create: (_) => BottomNavProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductTabProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(
          create: (_) => SearchProvider(),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: AppStrings.appName,

        theme: AppTheme.lightTheme,

        initialRoute: AppRoutes.splash,

        routes: {
          AppRoutes.splash: (context) => const SplashScreen(),
          AppRoutes.login: (context) => LoginScreen(),
          AppRoutes.register: (context) => RegisterScreen(),
          AppRoutes.dashboard: (context) => const MainScreen(),
          AppRoutes.productList: (context) => ProductListScreen(),
          AppRoutes.productDetail: (context) => ProductDetailScreen(),
          AppRoutes.cart: (context) => CartScreen(),
          //  AppRoutes.allProducts: (context) => AllProductScreen(),
          AppRoutes.favorite: (context) => FavoriteScreen(),
          AppRoutes.profile: (context) => ProfileScreen(),
        },
      ),
    );
  }
}
