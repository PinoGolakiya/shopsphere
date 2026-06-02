import 'dart:async';

import 'package:flutter/material.dart';
import '../data/models/product_model.dart';
import '../data/repository/product_repository.dart';

class ProductProvider extends ChangeNotifier {
  final ProductRepository repository;

  ProductProvider({required this.repository});

  final ScrollController scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();

  List<ProductModel> _allProducts = [];
  List<ProductModel> _products = [];

  List<ProductModel> get products => _products;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool _isLoadingMore = false;

  bool get isLoadingMore => _isLoadingMore;

  bool _isSearching = false;

  bool get isSearching => _isSearching;

  bool get isEmptyResult => _products.isEmpty && !_isLoading;

  String? _error;

  String? get error => _error;
  int _page = 0;
  final int _limit = 20;
  bool _hasMore = true;
  bool _isOffline = false;
  bool get isOffline => _isOffline;
  String _query = "";

  /// ================= INIT =================
  Future<void> initialize() async {
    scrollController.addListener(_paginationListener);
    await getProducts();
  }

  /// ================= GET FIRST PAGE =================
  Future<void> getProducts() async {
    try {
      _isLoading = true;
      _error = null;
      _isOffline = false;
      notifyListeners();

      _page = 0;
      _hasMore = true;

      final result = await repository
          .getProducts(limit: _limit, skip: 0)
          .timeout(const Duration(seconds: 10));

      _allProducts = result;
      _products = result;

    } catch (e) {
      debugPrint("Load Error: $e");

      _isOffline = true;
      _error = "Offline mode";

      // ✅ LOAD FROM CACHE AUTOMATICALLY
      final cached = await repository.localDataSource.getCachedProducts();

      _allProducts = cached;
      _products = cached;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// ================= LOAD MORE =================
  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore || _isSearching || _isOffline) return;

    try {
      _isLoadingMore = true;
      notifyListeners();

      _page++;

      final result = await repository.getProducts(
        limit: _limit,
        skip: _page * _limit,
      );

      if (result.isEmpty) {
        _hasMore = false;
      } else {
        _products.addAll(result);
        _allProducts.addAll(result);
      }
    } catch (e) {
      debugPrint("LoadMore Error: $e");
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  /// ================= SEARCH =================
  void searchProducts(String value) {
    _query = value.trim();

    if (_query.isEmpty) {
      _products = List.from(_allProducts);
    } else {
      _products = _allProducts.where((product) {
        final title = product.title.toLowerCase();
        final category = product.category.toLowerCase();
        final q = _query.toLowerCase();

        return title.contains(q) || category.contains(q);
      }).toList();
    }

    notifyListeners();
  }

  /// ================= TOGGLE SEARCH =================
  void toggleSearch() {
    _isSearching = !_isSearching;

    if (!_isSearching) {
      _query = "";
      searchController.clear();
      _products = List.from(_allProducts);
    }

    notifyListeners();
  }

  /// ================= REFRESH =================
  Future<void> refreshProducts() async {
    await getProducts();
  }

  /// ================= SCROLL LISTENER =================
  void _paginationListener() {
    if (!scrollController.hasClients) return;

    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 300) {
      loadMore();
    }
  }

  Future<void> retry() async {
    await getProducts();
  }

  @override
  void dispose() {
    scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }
}
