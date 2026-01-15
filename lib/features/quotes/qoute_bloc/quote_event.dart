abstract class QuoteEvent {}



class FilterByCategory extends QuoteEvent {
  final String category;
  FilterByCategory(this.category);
}


class ToggleFavourite extends QuoteEvent {
  final int quoteId;
  ToggleFavourite(this.quoteId);
}
class LoadFavourites extends QuoteEvent {}

class LoadQuotes extends QuoteEvent {
  final String? category;
  LoadQuotes({this.category});
}

class LoadMoreQuotes extends QuoteEvent {}

class SearchQuotes extends QuoteEvent {
  final String query;
  SearchQuotes(this.query);
}

class FilterByAuthor extends QuoteEvent {
  final String author;
  FilterByAuthor(this.author);
}

class RefreshQuotes extends QuoteEvent {}
