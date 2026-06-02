import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../auth/provider/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 2),
          () {
        if (mounted) {
          _navigate();
        }
      },
    );
  }

  void _navigate() {
    final authProvider = context.read<AuthProvider>();

    if (authProvider.isLoggedIn) {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.home,
      );
    } else {
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.login,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.primary,
              colorScheme.secondary,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),

              Container(
                padding: EdgeInsets.all(24.r),
                decoration: BoxDecoration(
                  color: colorScheme.onPrimary.withValues(
                    alpha: 0.15,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.shopping_bag_rounded,
                  size: 72.sp,
                  color: colorScheme.onPrimary,
                ),
              ),

              SizedBox(height: 24.h),

              Text(
                AppStrings.appName,
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium?.copyWith(
                  fontSize: 34.sp,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimary,
                  letterSpacing: 1.2,
                ),
              ),

              SizedBox(height: 10.h),

              Text(
                AppStrings.shoppingExperience,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(
                  fontSize: 16.sp,
                  color: colorScheme.onPrimary.withValues(
                    alpha: 0.85,
                  ),
                ),
              ),

              const Spacer(),

              SizedBox(
                width: 30.w,
                height: 30.h,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: colorScheme.onPrimary,
                ),
              ),

              SizedBox(height: 20.h),

              Text(
                AppStrings.loading,
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 14.sp,
                  color: colorScheme.onPrimary.withValues(
                    alpha: 0.80,
                  ),
                ),
              ),

              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}