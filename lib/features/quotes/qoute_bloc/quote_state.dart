import '../data/model/quote_model.dart';

class QuoteState {
  final List<Quote> quotes;
  final bool loading;
  final bool hasMore;
  final List<int> favourites;
  final String category;
  final String search;
  final String author;

  QuoteState({
    this.quotes = const [],
    this.loading = false,
    this.hasMore = true,
    this.favourites = const [],
    this.category = "All",
    this.search = "",
    this.author = "",
  });

  QuoteState copyWith({
    List<Quote>? quotes,
    bool? loading,
    bool? hasMore,
    List<int>? favourites,
    String? category,
    String? search,
    String? author,
  }) {
    return QuoteState(
      quotes: quotes ?? this.quotes,
      loading: loading ?? this.loading,
      hasMore: hasMore ?? this.hasMore,
      favourites: favourites ?? this.favourites,
      category: category ?? this.category,
      search: search ?? this.search,
      author: author ?? this.author,
    );
  }
}
