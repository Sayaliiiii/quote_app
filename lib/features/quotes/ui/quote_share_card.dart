import 'package:flutter/material.dart';

enum QuoteStyle { minimal, gradient, dark }

class QuoteShareCard extends StatelessWidget {
  final String quote;
  final String author;
  final QuoteStyle style;

  const QuoteShareCard({super.key, required this.quote, required this.author, required this.style});

  @override
  Widget build(BuildContext context) {
    BoxDecoration bg;

    switch (style) {
      case QuoteStyle.gradient:
        bg = const BoxDecoration(
          gradient: LinearGradient(colors: [Colors.deepPurple, Colors.purpleAccent]),
        );
        break;
      case QuoteStyle.dark:
        bg = const BoxDecoration(color: Colors.black);
        break;
      default:
        bg = const BoxDecoration(color: Colors.white);
    }

    return Container(
      width: 300,
      height: 400,
      padding: const EdgeInsets.all(24),
      decoration: bg,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(quote,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, color: style == QuoteStyle.dark ? Colors.white : Colors.black)),
          const SizedBox(height: 20),
          Text("- $author",
              style: TextStyle(color: style == QuoteStyle.dark ? Colors.white70 : Colors.black54))
        ],
      ),
    );
  }
}
