import '../data/model/collection_model.dart';

class CollectionState {
  final List<Collection> collections;
  final bool loading;
  final String? error;

  CollectionState({
    this.collections = const [],
    this.loading = false,
    this.error,
  });

  CollectionState copyWith({
    List<Collection>? collections,
    bool? loading,
    String? error,
  }) {
    return CollectionState(
      collections: collections ?? this.collections,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}
