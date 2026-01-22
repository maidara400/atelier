import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<String> items = [];

  void addItem(String product) {
    items.add(product);
    notifyListeners();
  }

  int get total => items.length;
}
