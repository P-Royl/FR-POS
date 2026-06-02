import 'package:flutter/material.dart';

class OrderProvider extends ChangeNotifier {
  List cart = [];

  void addItem(dynamic item) {
    cart.add(item);
    notifyListeners();
  }

  void removeItem(dynamic item) {
    cart.remove(item);
    notifyListeners();
  }
}