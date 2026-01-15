import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quote_project/features/quotes/qoute_bloc/quote_event.dart';
import 'package:quote_project/features/quotes/qoute_bloc/quote_state.dart';
import '../../auth/data/favourite_storage.dart';
import '../data/repository/quote_repository.dart';

class QuoteBloc extends Bloc<QuoteEvent, QuoteState> {
  final QuoteRepository repo;
  int page = 0;
  final int limit = 10;

  QuoteBloc(this.repo) : super(QuoteState()) {
    on<LoadQuotes>(_loadQuotes);
    on<LoadMoreQuotes>(_loadMore);
    on<ToggleFavourite>(_toggleFavourite);
    on<LoadFavourites>(_loadFavourites); //
    on<SearchQuotes>(_searchQuotes);
// new

  }

  Future<void> _loadQuotes(
      LoadQuotes event,
      Emitter<QuoteState> emit,
      ) async {
    emit(state.copyWith(loading: true, category: event.category));
    page = 0;

    final quotes = await repo.fetchQuotes(
      page,
      limit,
      category: event.category == "All" ? null : event.category,
      search: state.search,
    );

    emit(state.copyWith(
      quotes: quotes,
      loading: false,
      hasMore: quotes.length == limit,
    ));
  }

  Future<void> _searchQuotes(
      SearchQuotes event,
      Emitter<QuoteState> emit,
      ) async {
    emit(state.copyWith(search: event.query));
    add(LoadQuotes(category: state.category));
  }

  Future<void> _loadMore(
      LoadMoreQuotes e, Emitter<QuoteState> emit) async {
    if (!state.hasMore || state.loading) return;
    emit(state.copyWith(loading: true));
    page++;

    final more = await repo.fetchQuotes(
      page,
      limit,
      category: state.category,
      search: state.search,
      author: state.author,
    );

    emit(state.copyWith(
      quotes: [...state.quotes, ...more],
      loading: false,
      hasMore: more.length == limit,
    ));
  }

  Future<void> _search(
      SearchQuotes e, Emitter<QuoteState> emit) async {
    emit(state.copyWith(search: e.query));
    add(LoadQuotes());
  }

  Future<void> _filterAuthor(
      FilterByAuthor e, Emitter<QuoteState> emit) async {
    emit(state.copyWith(author: e.author));
    add(LoadQuotes());
  }

  Future<void> _refresh(
      RefreshQuotes e, Emitter<QuoteState> emit) async {
    add(LoadQuotes());
  }
  Future<void> _toggleFavourite(ToggleFavourite event, Emitter<QuoteState> emit) async {
    final favs = List<int>.from(state.favourites);

    if (favs.contains(event.quoteId)) {
      favs.remove(event.quoteId);
      await FavouriteStorage.removeFavourite(event.quoteId);
    } else {
      favs.add(event.quoteId);
      final quote = state.quotes.firstWhere((q) => q.id == event.quoteId);
      await FavouriteStorage.saveFavourite(quoteId: quote.id, quoteText: quote.text ?? '');
    }

    emit(state.copyWith(favourites: favs));
  }

  Future<void> _loadFavourites(LoadFavourites event, Emitter<QuoteState> emit) async {
    final favs = await FavouriteStorage.getFavourites(); // returns List<Map<String,dynamic>>
    final favIds = favs.map((e) => e['id'] as int).toList();
    emit(state.copyWith(favourites: favIds));
  }

}

