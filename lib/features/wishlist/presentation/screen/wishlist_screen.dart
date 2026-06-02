import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopsphere/core/constants/app_strings.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../products/data/models/product_model.dart';
import '../../../products/presentation/widgets/product_card.dart';
import '../../../products/provider/product_provider.dart';
import '../../../wishlist/provider/wishlist_provider.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  List<ProductModel> _wishlistProducts = [];

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _loadWishlist());
  }

  void _loadWishlist() {
    final wishlist = context.read<WishlistProvider>();
    final products = context.read<ProductProvider>().products;

    final favIds = wishlist.wishlistIds;

    _wishlistProducts = products
        .where((p) => favIds.contains(p.id))
        .toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wishlist"),
        centerTitle: true,
      ),

      body: Consumer<WishlistProvider>(
        builder: (context, wishlist, _) {
          final products = context.watch<ProductProvider>().products;

          final favProducts = products
              .where((p) => wishlist.wishlistIds.contains(p.id))
              .toList();

          if (favProducts.isEmpty) {
            return EmptyState(
              title: AppStrings.noWishlist,
              subtitle: AppStrings.startAddFavorites,
              icon: Icons.favorite_border,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {});
            },
            child: GridView.builder(
              padding: EdgeInsets.all(12.r),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
              ),
              itemCount: favProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(product: favProducts[index]);
              },
            ),
          );
        },
      ),
    );
  }
}