import 'package:flutter/material.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/products/data/models/product_model.dart';
import '../../features/products/presentation/screens/home_screen.dart';
import '../../features/products/presentation/screens/product_details_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';

import '../../features/wishlist/presentation/screen/wishlist_screen.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {

      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case AppRoutes.productDetails:
        final product = settings.arguments as ProductModel;

        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: product),
        );

      case AppRoutes.wishlist:
        return MaterialPageRoute(
          builder: (_) => const WishlistScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("Route Not Found")),
          ),
        );
    }
  }
}