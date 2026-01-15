import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouriteStorage {
  static const _favouritesKey = 'favourites';

  /// Get all favourites
  static Future<List<Map<String, dynamic>>> getFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favouritesKey) ?? [];

    final List<Map<String, dynamic>> favourites = [];
    for (var e in list) {
      try {
        final decoded = jsonDecode(e);
        if (decoded is Map<String, dynamic>) {
          favourites.add(decoded);
        } else if (decoded is int) {
          favourites.add({'id': decoded, 'text': ''});
        } else if (decoded is String) {
          favourites.add({'id': 0, 'text': decoded});
        }
      } catch (_) {
        favourites.add({'id': 0, 'text': e});
      }
    }

    return favourites;
  }

  /// Save quote as favourite
  static Future<void> saveFavourite({
    required int quoteId,
    required String quoteText,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favouritesKey) ?? [];

    final quoteMap = {'id': quoteId, 'text': quoteText};
    final quoteJson = jsonEncode(quoteMap);

    if (!list.contains(quoteJson)) {
      list.add(quoteJson);
      await prefs.setStringList(_favouritesKey, list);
      debugPrint("Added favourite: $quoteJson");
    } else {
      debugPrint("Favourite already exists: $quoteJson");
    }
  }

  /// Remove a favourite by ID
  static Future<void> removeFavourite(int quoteId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favouritesKey) ?? [];

    list.removeWhere((e) {
      try {
        final map = jsonDecode(e);
        return map['id'] == quoteId;
      } catch (_) {
        return false;
      }
    });

    await prefs.setStringList(_favouritesKey, list);
    debugPrint("Removed favourite ID: $quoteId");
  }

  /// Check if a quote is favourited
  static Future<bool> isFavourite(int quoteId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favouritesKey) ?? [];

    for (var e in list) {
      try {
        final map = jsonDecode(e);
        if (map['id'] == quoteId) return true;
      } catch (_) {}
    }
    return false;
  }

  /// Delete all favourites
  static Future<void> clearFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favouritesKey);
    debugPrint("Cleared all favourites");
  }
}
