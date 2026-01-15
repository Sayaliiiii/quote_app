import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/daily_quote_bloc.dart';

class DailyQuoteCard extends StatelessWidget {
  const DailyQuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DailyQuoteBloc, DailyQuoteState>(
      builder: (_, state) {
        if (state is DailyQuoteLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is DailyQuoteLoaded) {
          return Card(
            margin: const EdgeInsets.all(16),
            color: Colors.deepPurple,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text("Quote of the Day",
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 10),
                  Text(state.quote,
                      style: const TextStyle(color: Colors.white, fontSize: 18)),
                  const SizedBox(height: 8),
                  Text("- ${state.author}",
                      style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}

