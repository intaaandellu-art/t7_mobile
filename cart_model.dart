import 'package:flutter/material.dart';

class Product {
  final String nama;
  final int harga;
  final IconData icon;
  final Color warna;

  const Product(this.nama, this.harga, this.icon, this.warna);
}

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;
  int get totalItems => _items.length;
  int get totalHarga => _items.fold(0, (sum, p) => sum + p.harga);

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}