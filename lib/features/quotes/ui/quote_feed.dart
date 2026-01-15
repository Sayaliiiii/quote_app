import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:quote_project/features/quotes/qoute_bloc/quote_bloc.dart';
import 'package:quote_project/features/quotes/qoute_bloc/quote_event.dart';
import 'package:quote_project/features/quotes/qoute_bloc/quote_state.dart';

import '../../../core/constant.dart';
import '../../daily_quote/bloc/daily_quote_bloc.dart';
import '../../daily_quote/ui/daily_quote_card.dart';
import 'my_quote.dart';

class QuoteFeed extends StatefulWidget {
  const QuoteFeed({super.key});

  @override
  State<QuoteFeed> createState() => _QuoteFeedState();
}

class _QuoteFeedState extends State<QuoteFeed> {
  final ScrollController _controller = ScrollController();

  final categories = const [
    "All",
    "Motivation",
    "Love",
    "Success",
    "Wisdom",
    "Humor",
  ];

  @override
  void initState() {
    super.initState();
    context.read<DailyQuoteBloc>().add(LoadDailyQuote());

    _controller.addListener(() {
      if (_controller.position.pixels >=
          _controller.position.maxScrollExtent - 200) {
        final bloc = context.read<QuoteBloc>();
        if (bloc.state.hasMore && !bloc.state.loading) {
          bloc.add(LoadMoreQuotes());
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuoteBloc, QuoteState>(
      builder: (context, state) {
        return CustomScrollView(
          controller: _controller,
          slivers: [

            // 🌞 Daily Quote (Hero Card)
            SliverToBoxAdapter(
              child: const DailyQuoteCard(),
            ),

            // 🔍 Search Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                  ),
                  child: TextField(
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Search quotes...",
                      hintStyle: TextStyle(color: AppColors.subText),
                      prefixIcon: const Icon(Icons.search, color: Colors.white54),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(18),
                    ),
                    onChanged: (value) {
                      context.read<QuoteBloc>().add(SearchQuotes(value));
                    },
                  ),
                ),
              ),
            ),

            const SliverPadding(padding: EdgeInsets.only(top: 16)),

            // 🏷 Categories
            SliverToBoxAdapter(
              child: SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: categories.map((c) {
                    final selected = state.category == c;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.primary
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            context.read<QuoteBloc>().add(LoadQuotes(category: c));
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            child: Text(
                              c,
                              style: TextStyle(
                                color: selected ? Colors.white : AppColors.subText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SliverPadding(padding: EdgeInsets.only(top: 12)),

            // 📜 Quote Feed
            if (state.loading && state.quotes.isEmpty)
              const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (state.quotes.isEmpty)
              const SliverFillRemaining(
                child: Center(
                  child: Text(
                    "No quotes found",
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              )
            else
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final q = state.quotes[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: QuoteCard(
                        quote: q,
                        isFavourite: state.favourites.contains(q.id),
                        onFavouriteTap: () {
                          context.read<QuoteBloc>().add(ToggleFavourite(q.id));
                        },
                      ),
                    );
                  },
                  childCount: state.quotes.length,
                ),
              ),

            if (state.loading && state.quotes.isNotEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        );
      },
    );
  }

}

