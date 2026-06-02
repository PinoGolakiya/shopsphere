import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shopsphere/core/constants/app_strings.dart';

import '../../../core/constants/hive_boxes.dart';

class WishlistProvider extends ChangeNotifier {
  final Set<int> _wishlistIds = {};

  Set<int> get wishlistIds => _wishlistIds;

  int get wishlistCount => _wishlistIds.length;

  Future<void> initialize() async {
    final box = await Hive.openBox(HiveBoxes.wishlist);
    final ids = box.get('wishlist_ids', defaultValue: <int>[]) as List;
    _wishlistIds.clear();
    _wishlistIds.addAll(ids.map((e) => e as int));
    notifyListeners();
  }

  bool isFavorite(int productId) {
    return _wishlistIds.contains(productId);
  }

  Future<void> toggleFavorite(int productId) async {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }

    final box = await Hive.openBox(HiveBoxes.wishlist);

    await box.put('wishlist_ids', _wishlistIds.toList());

    notifyListeners();
  }

  String get badgeText {
    if (_wishlistIds.length > 9) {
      return AppStrings.favoriteCount;
    }

    return _wishlistIds.length.toString();
  }
  Future<void> clearWishlist() async {
    _wishlistIds.clear();
    final box = await Hive.openBox(HiveBoxes.wishlist);
    await box.clear();
    notifyListeners();
  }

}
