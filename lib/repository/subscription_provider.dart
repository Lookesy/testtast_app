import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionProvider with ChangeNotifier{
  bool _isSubscribed = false;

  bool get isSubscribed => _isSubscribed;

  Future<void> checkSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    _isSubscribed = prefs.getBool('isSubscribed') ?? false;
    notifyListeners();
  }

  Future<void> subscribe() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSubscribed', true);
    _isSubscribed = true;
    notifyListeners();
  }

  Future<void> unSubscribe() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSubscribed', false);
    _isSubscribed = false;
    notifyListeners();
  }
}