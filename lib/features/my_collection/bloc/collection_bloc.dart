import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/collection_storage.dart';
import '../data/model/collection_model.dart';
import '../data/repository/collection_repo.dart';
import 'collection_event.dart';
import 'collection_state.dart';

class CollectionBloc
    extends Bloc<CollectionEvent, CollectionState> {
  final CollectionRepository repo;

  CollectionBloc(this.repo) : super(CollectionState()) {
    on<LoadCollections>(_loadCollections);
    on<CreateCollection>(_createCollection);
    on<AddQuoteToCollection>(_addQuoteToCollection);
  }

  Future<void> _loadCollections(
      LoadCollections event, Emitter emit) async {
    emit(state.copyWith(loading: true));

    try {
      final collectionsNames = await CollectionStorage.getCollections();
      final collections = await Future.wait(
        collectionsNames.map((name) async => Collection(
          name: name,
          count: await CollectionStorage.getCount(name),
        )),
      );
      emit(state.copyWith(collections: collections, loading: false));

    } catch (e) {
      emit(state.copyWith(
        loading: false,
        error: e.toString(),
      ));
    }
  }

  Future<void> _createCollection(
      CreateCollection event, Emitter emit) async {
    await repo.createCollection(event.name);
    add(LoadCollections());
  }

  Future<void> _addQuoteToCollection(
      AddQuoteToCollection event, Emitter emit) async {
    await CollectionStorage.saveQuoteToCollection(
        quoteText: event.quoteText,

      collection: event.collectionId,
      quoteId: event.quoteId,
    );

    add(LoadCollections());
  }

}
