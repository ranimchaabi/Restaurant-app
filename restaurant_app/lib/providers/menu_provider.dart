import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/menu_item.dart';
import '../services/firebase_service.dart';

class MenuProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  List<Category> _categories = [];
  Map<String, List<MenuItem>> _menuItemsByCategory = {};
  String? _selectedCategoryId;
  bool _isLoading = false;
  String? _error;

  List<Category> get categories => _categories;
  Map<String, List<MenuItem>> get menuItemsByCategory => _menuItemsByCategory;
  String? get selectedCategoryId => _selectedCategoryId;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<MenuItem> getMenuItemsForCategory(String categoryId) {
    return _menuItemsByCategory[categoryId] ?? [];
  }

  Future<void> loadCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _categories = await _firebaseService.fetchCategories();
      if (_categories.isNotEmpty) {
        _selectedCategoryId = _categories.first.id;
        await loadMenuItems(_selectedCategoryId!);
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMenuItems(String categoryId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final items =
          await _firebaseService.fetchMenuItemsByCategory(categoryId);
      print('✅ Loaded ${items.length} items for category: $categoryId');
      _menuItemsByCategory[categoryId] = items;
      _selectedCategoryId = categoryId;
    } catch (e) {
      print('❌ Error in loadMenuItems: $e');
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    if (!_menuItemsByCategory.containsKey(categoryId)) {
      loadMenuItems(categoryId);
    } else {
      notifyListeners();
    }
  }
}
