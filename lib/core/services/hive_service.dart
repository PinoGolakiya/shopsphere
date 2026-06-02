import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  HiveService._();

  static const String productBox = 'products';

  static const String wishlistBox = 'wishlist';

  static Future<void> init() async {
    await Hive.initFlutter();

    await Hive.openBox(productBox);

    await Hive.openBox(wishlistBox);
  }
}
