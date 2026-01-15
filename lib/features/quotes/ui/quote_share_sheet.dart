import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import 'dart:io';

import '../data/repository/quote_repository.dart';
import 'quote_share_card.dart';

class QuoteShareSheet extends StatefulWidget {
  final String quote;
  final String author;

  const QuoteShareSheet({super.key, required this.quote, required this.author});

  @override
  State<QuoteShareSheet> createState() => _QuoteShareSheetState();
}

class _QuoteShareSheetState extends State<QuoteShareSheet> {
  final key = GlobalKey();
  QuoteStyle style = QuoteStyle.minimal;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          RepaintBoundary(
            key: key,
            child: QuoteShareCard(quote: widget.quote, author: widget.author, style: style),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: QuoteStyle.values.map((s) {
              return IconButton(icon: const Icon(Icons.style), onPressed: () => setState(() => style = s));
            }).toList(),
          ),
          ElevatedButton(
              child: const Text("Share Image"),
              onPressed: () async {
                File img = await QuoteRepository.createImage(key);
                await Share.shareXFiles([XFile(img.path)]);
              }),
          ElevatedButton(
              child: const Text("Share Text"),
              onPressed: () {
                Share.share("${widget.quote}\n\n— ${widget.author}");
              }),
        ],
      ),
    );
  }
}
