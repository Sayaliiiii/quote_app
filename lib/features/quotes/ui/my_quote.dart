import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quote_project/features/quotes/ui/quote_share_sheet.dart';
import '../../my_collection/data/collection_storage.dart';

import '../../auth/data/favourite_storage.dart';
import '../data/model/quote_model.dart';

class QuoteCard extends StatefulWidget {
  final Quote quote;
  final bool isFavourite;
  final VoidCallback onFavouriteTap;

  const QuoteCard({
    super.key,
    required this.quote,
    required this.isFavourite,
    required this.onFavouriteTap,
  });

  @override
  State<QuoteCard> createState() => _QuoteCardState();
}

class _QuoteCardState extends State<QuoteCard> {
  bool isSaved = false;

  @override
  void initState() {
    super.initState();
    _loadSavedState();
  }

  Future<void> _loadSavedState() async {
    final saved = await CollectionStorage.isQuoteSaved(widget.quote.id);
    if (mounted) setState(() => isSaved = saved);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.cardColor,
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.quote.text ?? '',
              style: const TextStyle(
                fontSize: 16,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "- ${widget.quote.author}",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                Row(
                  children: [
                    // 🔹 Toggleable Save to Collection
                    IconButton(
                      icon: Icon(
                        isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: isSaved ? Colors.blue : Colors.grey,
                      ),
                      onPressed: () async {
                        if (isSaved) {
                          await CollectionStorage.removeQuoteFromAllCollections(widget.quote.id);
                          setState(() => isSaved = false);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Removed from all collections")),
                          );
                        } else {
                          final saved = await _showSaveToCollection(context, widget.quote);
                          if (saved) setState(() => isSaved = true);
                        }
                      },

                    ),

                    // Favourite
                    IconButton(
                      icon: Icon(
                        widget.isFavourite ? Icons.favorite : Icons.favorite_border,
                        color: widget.isFavourite ? Colors.red : Colors.grey,
                      ),
                      onPressed: () async {
                        if (widget.isFavourite) {
                          await FavouriteStorage.removeFavourite(widget.quote.id);
                        } else {
                          await FavouriteStorage.saveFavourite(
                              quoteId: widget.quote.id,
                              quoteText: widget.quote.text ?? '');
                        }
                        widget.onFavouriteTap();
                      },
                    ),

                    // Share
                    IconButton(
                      icon: const Icon(Icons.share),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (_) => QuoteShareSheet(
                            quote: widget.quote.text ?? '',
                            author: widget.quote.author ?? '',
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Returns true if user saved quote to collection
  Future<bool> _showSaveToCollection(BuildContext context, Quote quote) async {
    final collections = await CollectionStorage.getCollections();

    if (collections.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Create a collection first")),
      );
      return false;
    }

    return await showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Save to Collection"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: collections.map((c) {
              return ListTile(
                title: Text(c),
                onTap: () async {
                  await CollectionStorage.saveQuoteToCollection(
                    collection: c,
                    quoteId: quote.id,
                    quoteText: quote.text ?? '',
                  );
                  Navigator.pop(context, true); // signal saved
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Saved to $c")),
                  );
                },
              );
            }).toList(),
          ),
        );
      },
    ) ??
        false;
  }
}

