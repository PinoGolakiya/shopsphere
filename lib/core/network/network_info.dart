import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class NetworkProvider extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();

  bool _isOnline = true;
  bool get isOnline => _isOnline;

  NetworkProvider() {
    _init();
  }

  void _init() {
    _connectivity.onConnectivityChanged.listen((result) async {
      await _checkRealInternet();
    });
  }

  Future<void> checkNow() async {
    await _checkRealInternet();
  }

  Future<void> _checkRealInternet() async {
    try {
      final result = await _connectivity.checkConnectivity();

      if (result.contains(ConnectivityResult.none)) {
        _isOnline = false;
      } else {
        // 🔥 REAL INTERNET CHECK (IMPORTANT)
        final lookup = await InternetAddress.lookup('google.com');
        _isOnline = lookup.isNotEmpty && lookup[0].rawAddress.isNotEmpty;
      }
    } catch (e) {
      _isOnline = false;
    }

    notifyListeners();
  }
}