abstract class CollectionEvent {}

class LoadCollections extends CollectionEvent {}

class CreateCollection extends CollectionEvent {
  final String name;
  CreateCollection(this.name);
}

class AddQuoteToCollection extends CollectionEvent {
  final String collectionId;
  final int quoteId;
  final String quoteText; // ✅ add this


  AddQuoteToCollection( {
    required this.collectionId,
    required this.quoteId,
    required this.quoteText,
  });
}
