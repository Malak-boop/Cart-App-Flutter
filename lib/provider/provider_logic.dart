import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/user_model.dart';

class ProviderLogic extends ChangeNotifier {
  final List<Product> products = [
    Product(name: "Smart Watch", price: 120.0, icon: Icons.watch),
    Product(name: "Headphones", price: 80.0, icon: Icons.headphones),
    Product(name: "Laptop", price: 950.0, icon: Icons.laptop),
    Product(name: "Camera", price: 400.0, icon: Icons.camera_alt),
    Product(name: "ٍSmartPhone", price: 500.0, icon: Icons.phone_android),
    Product(name: "Tablet", price: 400.0, icon: Icons.tablet),
    Product(name: "Bag", price: 90.0, icon: Icons.wallet_travel),
    Product(name: "Cable", price: 40.0, icon: Icons.cable),
  ];
  final List<Product> cartList = [];

  void addToList(Product item) {
    if (!item.added) {
      item.quantity++;
      item.added = true;
      cartList.add(item);
    }
    notifyListeners();
  }

  void removefromList(Product item) {
    if (item.added) {
      item.quantity = 0;
      item.added = false;
      cartList.remove(item);
    }
    notifyListeners();
  }

  void increment(Product item) {
    item.quantity++;
    notifyListeners();
  }

  void decrement(Product item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else
      removefromList(item);
    notifyListeners();
  }

  double calculateTotal() {
    double total = 0;
    for (Product item in cartList) {
      total += item.price * item.quantity;
    }
    return total;
  }
}
