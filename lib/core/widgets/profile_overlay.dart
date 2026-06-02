import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopsphere/core/constants/app_strings.dart';

import '../../features/auth/provider/auth_provider.dart';
import '../../features/wishlist/provider/wishlist_provider.dart';
import '../routes/app_routes.dart';
import '../theme/theme_provider.dart';

class ProfileOverlay {
  static OverlayEntry? _entry;

  static void show({
    required BuildContext context,
    required GlobalKey anchorKey,
    required AuthProvider auth,
    required VoidCallback onLogout,
    required VoidCallback onToggleTheme,
  }) {
    hide();

    final renderBox = anchorKey.currentContext!.findRenderObject() as RenderBox;

    final position = renderBox.localToGlobal(Offset.zero);

    _entry = OverlayEntry(
      builder: (context) {
        return Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              /// OUTSIDE TAP CLOSE
              GestureDetector(
                onTap: hide,
                child: Container(
                  color: Colors.transparent,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),

              /// POSITIONED BELOW ICON
              Positioned(
                left: position.dx,
                top: position.dy + 50.h,
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    width: 220.w,
                    padding: EdgeInsets.all(14.r),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          dense: true,
                          leading: CircleAvatar(
                            radius: 16.r,
                            backgroundColor: Colors.deepPurple,
                            child: Text(
                              auth.firstName.isNotEmpty
                                  ? auth.firstName[0].toUpperCase()
                                  : "U",
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          title: Text(
                            "${auth.firstName} ${auth.lastName}",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        const Divider(),

                        /// 🌙 / ☀ TOGGLE
                        Consumer<ThemeProvider>(
                          builder: (_, t, __) {
                            final isDark = t.themeMode == ThemeMode.dark;

                            return ListTile(
                              dense: true,
                              leading: Icon(
                                isDark ? Icons.dark_mode : Icons.light_mode,
                              ),
                              title: const Text(AppStrings.theme),
                              onTap: () {
                                t.updateTheme(
                                  isDark ? ThemeMode.light : ThemeMode.dark,
                                );
                              },
                            );
                          },
                        ),

                        const Divider(),

                        ListTile(
                          dense: true,
                          leading: const Icon(Icons.logout),
                          title: const Text(AppStrings.logout),
                          onTap: () async {
                            ProfileOverlay.hide();

                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRoutes.login,
                              (route) => false,
                            );
                            context.read<WishlistProvider>().clearWishlist();
                            context.read<AuthProvider>().logout();
                            context.read<ThemeProvider>().logoutFlag();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    Overlay.of(context).insert(_entry!);
  }

  static void hide() {
    _entry?.remove();
    _entry = null;
  }
}
