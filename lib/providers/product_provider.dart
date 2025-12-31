import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/category.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Product> _productsByCategory = [];
  List<Category> _categories = [];
  bool isLoading = true;
  bool isCategoryLoading = true;

  List<Product> get products => _products;
  List<Product> get productsByCategory => _productsByCategory;
  List<Category> get categories => _categories;

  Future<void> fetchAllProducts() async {
    if (! isLoading) return;
    isLoading = true;
    notifyListeners();
    try {
      final url = Uri.parse('https://dummyjson.com/products? limit=100');
      final resp = await http.get(url);
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        final List<Product> ps = (data['products'] as List)
            .map((j) => Product.fromJson(j))
            .toList();
        _products = ps;
      } else {
        _products = [];
      }
    } catch (e) {
      print('Error fetching products: $e');
      _products = [];
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> fetchCategories() async {
    if (!isCategoryLoading) return;
    isCategoryLoading = true;
    notifyListeners();
    try {
      final url = Uri.parse('https://dummyjson.com/products/categories');
      final resp = await http.get(url);
      if (resp.statusCode == 200) {
        final List<Category> cats = (jsonDecode(resp. body) as List)
            .map((j) => Category.fromJson(j))
            .toList();
        _categories = cats;
      } else {
        _categories = [];
      }
    } catch (e) {
      print('Error fetching categories:  $e');
      _categories = [];
    }
    isCategoryLoading = false;
    notifyListeners();
  }

  Future<void> fetchProductsByCategory(String categorySlug) async {
    try {
      final url = Uri. parse(
          'https://dummyjson.com/products/category/$categorySlug?limit=100');
      final resp = await http.get(url);
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        final List<Product> ps = (data['products'] as List)
            .map((j) => Product.fromJson(j))
            .toList();
        _productsByCategory = ps;
      } else {
        _productsByCategory = [];
      }
    } catch (e) {
      print('Error fetching products by category: $e');
      _productsByCategory = [];
    }
    notifyListeners();
  }
}