import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CollectionStorage {
  static const _collectionsKey = 'collections';
  static Future<void> deleteCollection(String collection) async {
    final prefs = await SharedPreferences.getInstance();

    // Remove collection name from main list
    final collections = prefs.getStringList(_collectionsKey) ?? [];
    collections.remove(collection);
    await prefs.setStringList(_collectionsKey, collections);

    // Remove all quotes inside the collection
    await prefs.remove('collection_$collection');

    debugPrint("Deleted collection: $collection");
  }


  /// Get all collections
  static Future<List<String>> getCollections() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_collectionsKey) ?? [];
  }

  /// Create collection
  static Future<void> createCollection(String name) async {
    final prefs = await SharedPreferences.getInstance();
    final collections = prefs.getStringList(_collectionsKey) ?? [];

    if (!collections.contains(name)) {
      collections.add(name);
      await prefs.setStringList(_collectionsKey, collections);
      await prefs.setStringList('collection_$name', []);
    }
  }

  /// Save quote to collection
  static Future<void> saveQuoteToCollection({
    required String collection,
    required int quoteId,
    required String quoteText,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'collection_$collection';

    final quotes = prefs.getStringList(key) ?? [];

    // Prepare quote as JSON
    final quoteMap = {'id': quoteId, 'text': quoteText};
    final quoteJson = jsonEncode(quoteMap);

    // Debug
    debugPrint("Saving quote to $key: $quoteJson");
    debugPrint("Before save, list: $quotes");

    if (!quotes.contains(quoteJson)) {
      quotes.add(quoteJson);
      await prefs.setStringList(key, quotes);
      debugPrint("Quote saved! New list: $quotes");
    } else {
      debugPrint("Quote already exists, skipping save.");
    }
  }

  /// Get quote IDs of a collection

  static Future<List<Map<String, dynamic>>> getQuotesOfCollection(String collection) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('collection_$collection') ?? [];

    final List<Map<String, dynamic>> quotes = [];

    for (var e in list) {
      try {
        final decoded = jsonDecode(e);
        if (decoded is Map<String, dynamic>) {
          quotes.add(decoded);
        } else if (decoded is int) {
          // old format: just an int ID
          quotes.add({'id': decoded, 'text': ''});
        } else if (decoded is String) {
          // fallback: treat as text with no ID
          quotes.add({'id': 0, 'text': decoded});
        }
      } catch (_) {
        // If it's plain text not JSON, store as text with id=0
        quotes.add({'id': 0, 'text': e});
      }
    }

    return quotes;
  }


  /// Count quotes in collection
  static Future<int> getCount(String collection) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('collection_$collection')?.length ?? 0;
  }
  static Future<void> removeQuoteFromAllCollections(int quoteId) async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((k) => k.startsWith('collection_'));
    for (var key in keys) {
      final quotes = prefs.getStringList(key) ?? [];
      quotes.removeWhere((e) {
        try {
          final map = jsonDecode(e);
          return map['id'] == quoteId;
        } catch (_) {
          return false;
        }
      });
      await prefs.setStringList(key, quotes);
    }
  }

  static Future<void> removeQuoteFromCollection({
    required String collection,
    required int quoteId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'collection_$collection';
    final quotes = prefs.getStringList(key) ?? [];

    quotes.removeWhere((e) {
      try {
        final map = jsonDecode(e);
        return map['id'] == quoteId; // remove if ID matches
      } catch (_) {
        return false;
      }
    });

    print('Removed quoteId $quoteId from $collection');
    await prefs.setStringList(key, quotes);
  }

  static Future<bool> isQuoteSaved(int quoteId) async {
    final collections = await getCollections();

    for (final c in collections) {
      final quotes = await getQuotesOfCollection(c);
      if (quotes.any((q) => q['id'] == quoteId)) {
        return true;
      }
    }
    return false;
  }
}
