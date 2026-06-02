import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../wishlist/provider/wishlist_provider.dart';
import '../../data/models/product_model.dart';
import '../../provider/product_provider.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final productProvider = context.watch<ProductProvider>();

    return Consumer<WishlistProvider>(
      builder: (context, wishlist, child) {
        final isFav = wishlist.isFavorite(product.id);

        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.productDetails,
              arguments: product,
            );
            productProvider.toggleSearch();
          },
          child: Container(
            decoration: BoxDecoration(
              color: colorScheme.surface,

              borderRadius: BorderRadius.circular(20.r),

              border: Border.all(
                color: colorScheme.outline.withValues(alpha: 0.2),
              ),

              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.35)
                      : Colors.black.withValues(alpha: 0.08),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ================= IMAGE =================
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20.r),
                      ),
                      child: Image.network(
                        product.thumbnail,
                        height: 140.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    /// FAVORITE BUTTON
                    Positioned(
                      top: 10,
                      right: 10,
                      child: GestureDetector(
                        onTap: () => wishlist.toggleFavorite(product.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            gradient: isFav
                                ? const LinearGradient(
                                    colors: [Colors.red, Colors.pink],
                                  )
                                : null,
                            color: isFav
                                ? null
                                : colorScheme.surface.withValues(alpha: 0.7),

                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isFav
                                  ? Colors.transparent
                                  : colorScheme.outline.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            size: 18.sp,
                            color: isFav ? Colors.white : colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                /// ================= DETAILS =================
                Padding(
                  padding: EdgeInsets.all(12.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TITLE
                      Text(
                        product.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),

                      SizedBox(height: 6.h),

                      /// CATEGORY
                      Text(
                        product.category,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),

                      SizedBox(height: 10.h),

                      /// PRICE + RATING
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "₹${product.price}",
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ),

                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? colorScheme.surfaceContainerHighest
                                  : Colors.amber.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: Colors.amber.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  size: 14.sp,
                                  color: Colors.amber,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  product.rating.toString(),
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
