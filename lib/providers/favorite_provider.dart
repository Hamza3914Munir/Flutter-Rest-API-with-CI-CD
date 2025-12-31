import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';
import 'dart:convert';

class FavoriteProvider with ChangeNotifier {
  List<Product> _favorites = [];
  bool isLoading = true;

  List<Product> get favorites => _favorites;

  Future<void> loadFavorites() async {
    if (!isLoading) return;
    isLoading = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final favList = prefs.getStringList('favorites') ?? [];
      _favorites = favList
          .map((f) => Product.fromJson(jsonDecode(f)))
          .toList();
    } catch (e) {
      print('Error loading favorites: $e');
      _favorites = [];
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> addToFavorites(Product p) async {
    if (_favorites. any((e) => e.id == p.id)) {
      print('Product already in favorites');
      return;
    }
    _favorites.add(p);
    await _save();
  }

  Future<void> removeFromFavorites(int id) async {
    _favorites.removeWhere((e) => e.id == id);
    await _save();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favList =
      _favorites.map((e) => jsonEncode(e.toJson())).toList();
      await prefs. setStringList('favorites', favList);
      notifyListeners();
    } catch (e) {
      print('Error saving favorites: $e');
    }
  }
}