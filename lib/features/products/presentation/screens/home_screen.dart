import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopsphere/core/constants/app_strings.dart';

import '../../../../core/network/network_info.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/profile_overlay.dart';
import '../../../auth/provider/auth_provider.dart';
import '../../../wishlist/provider/wishlist_provider.dart';
import '../../provider/product_provider.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _profileKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ProductProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final product = context.watch<ProductProvider>();
    final wishlist = context.watch<WishlistProvider>();
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /// ================= APP BAR =================
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                children: [
                  GestureDetector(
                    key: _profileKey,
                    onTap: () {
                      ProfileOverlay.show(
                        context: context,
                        anchorKey: _profileKey,
                        auth: auth,
                        onLogout: () {
                          ProfileOverlay.hide();
                          auth.logout();
                        },
                        onToggleTheme: () {
                          ProfileOverlay.hide();
                        },
                      );
                    },
                    child: CircleAvatar(
                      radius: 18.r,
                      backgroundColor: Colors.deepPurple,
                      child: Text(
                        auth.firstName.isNotEmpty
                            ? auth.firstName[0].toUpperCase()
                            : "U",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),

                  SizedBox(width: 12.w),

                  /// SEARCH
                  Expanded(
                    child: Selector<ProductProvider, bool>(
                      selector: (_, p) => p.isSearching,
                      builder: (_, isSearching, __) {
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: isSearching
                              ? CustomTextField(
                                  controller: product.searchController,
                                  label: AppStrings.searchProducts,
                                  prefixIcon: Icons.search,
                                  textInputAction: TextInputAction.search,
                                  onTogglePassword: null,
                                  validator: null,
                                  onChanged: (value) {
                                    product.searchProducts(value);
                                    if (value.isEmpty) {
                                      product.toggleSearch();
                                    }
                                  },
                                  keyboardType: TextInputType.text,
                                )
                              : Text(
                                  AppStrings.appName,
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        );
                      },
                    ),
                  ),

                  /// SEARCH BUTTON (FIXED)
                  IconButton(
                    icon: Icon(
                      product.isSearching ? Icons.close : Icons.search,
                    ),
                    onPressed: () {
                      product.toggleSearch();
                    },
                  ),

                  /// WISHLIST
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.wishlist);
                    },
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(
                          wishlist.wishlistCount > 0
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: wishlist.wishlistCount > 0 ? Colors.red : null,
                        ),
                        if (wishlist.wishlistCount > 0)
                          Positioned(
                            right: -12,
                            top: -10,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 5.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Text(
                                wishlist.wishlistCount > 9
                                    ? AppStrings.favoriteCount
                                    : wishlist.wishlistCount.toString(),
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// ================= BODY =================
            Expanded(
              child: product.isLoading
                  ? const AppShimmer()
                  : product.products.isEmpty
                  ? const EmptyState(
                      title: AppStrings.noProduct,
                      subtitle: AppStrings.trySearching,
                      icon: Icons.shopping_bag_outlined,
                    )
                  : RefreshIndicator(
                      onRefresh: product.refreshProducts,
                      child: GridView.builder(
                        controller: product.scrollController,
                        padding: EdgeInsets.all(12.r),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                        ),
                        itemCount: product.products.length,
                        itemBuilder: (context, index) {
                          return ProductCard(product: product.products[index]);
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
