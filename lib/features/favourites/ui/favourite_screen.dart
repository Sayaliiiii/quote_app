import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../quotes/qoute_bloc/quote_bloc.dart';
import '../../quotes/qoute_bloc/quote_event.dart';
import '../../quotes/qoute_bloc/quote_state.dart';
import '../../quotes/ui/my_quote.dart';

class FavouriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Load favourites on screen open
    context.read<QuoteBloc>().add(LoadFavourites());

    return BlocBuilder<QuoteBloc, QuoteState>(
      builder: (context, state) {
        final favQuotes = state.quotes
            .where((q) => state.favourites.contains(q.id))
            .toList();

        if (state.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (favQuotes.isEmpty) {
          return const Center(child: Text("No favourites yet"));
        }

        return ListView.builder(
          itemCount: favQuotes.length,
          itemBuilder: (_, i) {
            final q = favQuotes[i];
            return QuoteCard(
              quote: q,
              isFavourite: true,
              onFavouriteTap: () {
                context.read<QuoteBloc>().add(ToggleFavourite(q.id));
              },
            );
          },
        );
      },
    );
  }
}

