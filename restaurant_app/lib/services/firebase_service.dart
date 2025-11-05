import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category.dart';
import '../models/menu_item.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Category>> fetchCategories() async {
    try {
      final snapshot = await _firestore
          .collection('categories')
          .orderBy('order', descending: false)
          .get();

      final categories = snapshot.docs
          .map((doc) {
            final data = doc.data();
            data['id'] = doc.id; // Add document ID to the data
            print('📁 Category: ${data['name']} (id: ${doc.id})');
            return Category.fromJson(data);
          })
          .toList();
      
      print('✅ Loaded ${categories.length} categories');
      return categories;
    } catch (e) {
      print('❌ Error fetching categories: $e');
      throw Exception('Failed to fetch categories: $e');
    }
  }

  Future<List<MenuItem>> fetchMenuItemsByCategory(String categoryId) async {
    try {
      final snapshot = await _firestore
          .collection('menu_items')
          .where('category_id', isEqualTo: categoryId)
          .where('available', isEqualTo: true)
          .get();

      print('🔍 Fetching menu items for category: $categoryId');
      print('📊 Found ${snapshot.docs.length} items');
      
      final items = <MenuItem>[];
      for (var doc in snapshot.docs) {
        try {
          final data = doc.data();
          data['id'] = doc.id; // Add document ID to the data
          
          // Validate required fields before parsing
          if (data['name'] == null || data['name'].toString().isEmpty) {
            print('⚠️ Skipping item ${doc.id}: missing or empty name');
            continue;
          }
          if (data['category_id'] == null) {
            print('⚠️ Skipping item ${doc.id}: missing category_id');
            continue;
          }
          if (data['price'] == null) {
            print('⚠️ Skipping item ${doc.id}: missing price');
            continue;
          }
          
          print('  - Item: ${data['name']} (category_id: ${data['category_id']})');
          items.add(MenuItem.fromJson(data));
        } catch (e) {
          print('⚠️ Error parsing item ${doc.id}: $e');
          // Continue with next item instead of failing completely
          continue;
        }
      }
      
      print('✅ Successfully loaded ${items.length} valid items');
      return items;
    } catch (e) {
      print('❌ Error fetching menu items: $e');
      throw Exception('Failed to fetch menu items: $e');
    }
  }

  Future<List<MenuItem>> fetchAllMenuItems() async {
    try {
      final snapshot = await _firestore
          .collection('menu_items')
          .where('available', isEqualTo: true)
          .get();

      final items = <MenuItem>[];
      for (var doc in snapshot.docs) {
        try {
          final data = doc.data();
          data['id'] = doc.id; // Add document ID to the data
          
          // Validate required fields before parsing
          if (data['name'] == null || data['name'].toString().isEmpty) {
            print('⚠️ Skipping item ${doc.id}: missing or empty name');
            continue;
          }
          if (data['category_id'] == null) {
            print('⚠️ Skipping item ${doc.id}: missing category_id');
            continue;
          }
          if (data['price'] == null) {
            print('⚠️ Skipping item ${doc.id}: missing price');
            continue;
          }
          
          items.add(MenuItem.fromJson(data));
        } catch (e) {
          print('⚠️ Error parsing item ${doc.id}: $e');
          // Continue with next item instead of failing completely
          continue;
        }
      }
      
      return items;
    } catch (e) {
      throw Exception('Failed to fetch menu items: $e');
    }
  }
}