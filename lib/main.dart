import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopsphere/core/network/network_info.dart';
import 'package:shopsphere/features/auth/presentation/login_screen.dart';
import 'package:shopsphere/features/products/presentation/screens/home_screen.dart';

import 'core/network/dio_client.dart';
import 'core/routes/app_router.dart';
import 'core/routes/app_routes.dart';
import 'core/services/hive_service.dart';
import 'core/services/shared_pref_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/auth/provider/auth_provider.dart';
import 'features/products/data/datasource/product_local_datasource.dart';
import 'features/products/data/datasource/product_remote_datasource.dart';
import 'features/products/data/repository/product_repository.dart';
import 'features/products/provider/product_provider.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'features/wishlist/provider/wishlist_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefService.init();
  await HiveService.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => NetworkProvider()),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(
            repository: ProductRepository(
              remoteDataSource: ProductRemoteDataSource(dioClient: DioClient()),
              localDataSource: ProductLocalDataSource(),
            ),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final provider = WishlistProvider();
            provider.initialize();
            return provider;
          },
        ),
      ],
      child: const ShopSphere(),
    ),
  );
}

class ShopSphere extends StatelessWidget {
  const ShopSphere({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,

              theme: AppTheme.lightTheme(),
              darkTheme: AppTheme.darkTheme(),
              themeMode: themeProvider.themeMode,
              initialRoute: AppRoutes.splash,
              onGenerateRoute: AppRouter.onGenerateRoute,
            );
          },
        );
      },
    );
  }
}
