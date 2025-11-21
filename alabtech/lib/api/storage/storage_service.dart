import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/list_model.dart';

class StorageService {
  static const String _boxName = 'posts_cache';
  static const String _postsKey = 'posts_list';

  static Future<void> initHive() async {
    await Hive.initFlutter();
    try {
      await Hive.openBox<String>(_boxName);
    } catch (e) {}
  }

  static Future<void> savePosts(List<ListModel> posts) async {
    try {
      final box = Hive.box<String>(_boxName);
      final jsonList = posts.map((post) => jsonEncode(post.toJson())).toList();
      final jsonString = jsonEncode(jsonList);
      await box.put(_postsKey, jsonString);
    } catch (e) {}
  }

  static Future<List<ListModel>> loadCachedPosts() async {
    try {
      final box = Hive.box<String>(_boxName);
      final jsonString = box.get(_postsKey);

      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      final jsonList = jsonDecode(jsonString) as List<dynamic>;
      final posts = <ListModel>[];

      for (var jsonStr in jsonList) {
        try {
          final jsonMap = jsonDecode(jsonStr) as Map<String, dynamic>;
          posts.add(ListModel.fromJson(jsonMap));
        } catch (e) {}
      }

      return posts;
    } catch (e) {
      return [];
    }
  }

  static Future<void> clearCache() async {
    try {
      final box = Hive.box<String>(_boxName);
      await box.delete(_postsKey);
    } catch (e) {}
  }

  static Future<bool> hasCachedPosts() async {
    try {
      final box = Hive.box<String>(_boxName);
      return box.containsKey(_postsKey);
    } catch (e) {
      return false;
    }
  }
}
