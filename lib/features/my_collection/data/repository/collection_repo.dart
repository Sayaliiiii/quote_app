
import '../collection_storage.dart';
import '../model/collection_model.dart';



class CollectionRepository {
  /// Fetch collections with quote count
  Future<List<Collection>> fetchCollections() async {
    final collections = await CollectionStorage.getCollections();

    final result = <Collection>[];

    for (final name in collections) {
      final count = await CollectionStorage.getCount(name);
      result.add(
        Collection(
          name: name,
          count: count,
        ),
      );
    }

    return result;
  }

  Future<void> createCollection(String name) async {
    await CollectionStorage.createCollection(name);
  }

  Future<void> addQuoteToCollection(
      String collectionName,
      String quoteText,
      int quoteId,
      ) async {
    await CollectionStorage.saveQuoteToCollection(
      quoteText: quoteText,


      collection: collectionName,
      quoteId: quoteId,
    );
  }
}

