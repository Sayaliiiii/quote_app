import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/daily_quote_service.dart';

abstract class DailyQuoteEvent {}
class LoadDailyQuote extends DailyQuoteEvent {}

abstract class DailyQuoteState {}
class DailyQuoteLoading extends DailyQuoteState {}
class DailyQuoteLoaded extends DailyQuoteState {
  final String quote;
  final String author;
  DailyQuoteLoaded(this.quote, this.author);
}
class DailyQuoteError extends DailyQuoteState {}

class DailyQuoteBloc extends Bloc<DailyQuoteEvent, DailyQuoteState> {
  DailyQuoteBloc() : super(DailyQuoteLoading()) {
    on<LoadDailyQuote>((event, emit) async {
      emit(DailyQuoteLoading());
      debugPrint("DailyQuoteBloc: LoadDailyQuote event fired");

      try {
        final quoteData = await DailyQuoteService.getTodayQuote();

        if (quoteData == null) {
          debugPrint("DailyQuoteBloc: No quote returned from service");
          emit(DailyQuoteError());
        } else {
          debugPrint("DailyQuoteBloc: Quote loaded: $quoteData");
          emit(DailyQuoteLoaded(
            quoteData["quote"] ?? "",
            quoteData["author"] ?? "Unknown",
          ));
        }
      } catch (e, s) {
        debugPrint("DailyQuoteBloc: Exception caught $e\n$s");
        emit(DailyQuoteError());
      }
    });
  }
}



