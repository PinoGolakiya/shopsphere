import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopsphere/core/constants/app_strings.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../provider/auth_provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();

    final colorScheme = Theme.of(context).colorScheme;

    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.r),
          child: Form(
            key: authProvider.formKey,
            child: Column(
              children: [
                SizedBox(height: 30.h),

                Container(
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.shopping_bag_rounded,
                    size: 55.sp,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),

                SizedBox(height: 20.h),

                Text(
                  AppStrings.welcomeBack,
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8.h),

                Text(
                  AppStrings.continueShopping,
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 35.h),

                Card(
                  child: Padding(
                    padding: EdgeInsets.all(20.r),
                    child: Column(
                      children: [
                        CustomTextField(
                          controller: authProvider.firstNameController,
                          label: AppStrings.firstName,
                          prefixIcon: Icons.person_outline,
                          validator: Validators.validateFirstName,
                        ),

                        SizedBox(height: 16.h),

                        CustomTextField(
                          controller: authProvider.lastNameController,
                          label: AppStrings.lastName,
                          prefixIcon: Icons.badge_outlined,
                          validator: Validators.validateLastName,
                        ),

                        SizedBox(height: 16.h),

                        CustomTextField(
                          controller: authProvider.emailController,
                          label: AppStrings.email,
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: Validators.validateEmail,
                        ),

                        SizedBox(height: 16.h),

                        Selector<AuthProvider, bool>(
                          selector: (_, provider) => provider.obscurePassword,
                          builder: (context, obscurePassword, child) {
                            return CustomTextField(
                              controller: authProvider.passwordController,
                              label: AppStrings.password,
                              prefixIcon: Icons.lock_outline,
                              obscureText: obscurePassword,
                              onTogglePassword:
                                  authProvider.togglePasswordVisibility,
                              validator: Validators.validatePassword,
                              textInputAction: TextInputAction.done,
                            );
                          },
                        ),

                        SizedBox(height: 30.h),

                        Selector<AuthProvider, bool>(
                          selector: (_, provider) => provider.isLoading,
                          builder: (context, isLoading, child) {
                            return CustomButton(
                              title: AppStrings.login,
                              isLoading: isLoading,
                              onPressed: () async {
                                final success = await authProvider.login();
                                if (!context.mounted) return;
                                if (success) {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    AppRoutes.home,
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24.h),

                Text(
                  AppStrings.dummyAuthentication,
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
