import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/collection_bloc.dart';
import '../bloc/collection_event.dart';
import '../data/collection_storage.dart';

class CollectionDetailScreen extends StatefulWidget {
  final String collectionName;

  const CollectionDetailScreen({super.key, required this.collectionName});

  @override
  State<CollectionDetailScreen> createState() => _CollectionDetailScreenState();
}

class _CollectionDetailScreenState extends State<CollectionDetailScreen> {
  List<Map<String, dynamic>> quotes = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadQuotes();
  }

  /// Load quotes from SharedPreferences
  Future<void> _loadQuotes() async {
    setState(() => loading = true);
    quotes = await CollectionStorage.getQuotesOfCollection(widget.collectionName);
    setState(() => loading = false);
  }

  /// Add a new quote
  void _addQuote() async {
    final idController = TextEditingController();
    final textController = TextEditingController();

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Quote"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: idController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Quote ID",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: textController,
              decoration: const InputDecoration(
                hintText: "Quote Text",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final id = int.tryParse(idController.text.trim());
              final text = textController.text.trim();
              if (id != null && text.isNotEmpty) {
                Navigator.pop(context, {'id': id, 'text': text});
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );

    if (result != null) {
      await CollectionStorage.saveQuoteToCollection(
        collection: widget.collectionName,
        quoteId: result['id'],
        quoteText: result['text'],
      );
      _loadQuotes(); // reload after adding
      context.read<CollectionBloc>().add(LoadCollections());
    }
  }

  /// Delete the entire collection
  void _deleteCollection() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Collection"),
        content: Text(
            "Are you sure you want to delete the collection '${widget.collectionName}'? This will remove all quotes inside."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Delete")),
        ],
      ),
    );

    if (confirm == true) {
      await CollectionStorage.deleteCollection(widget.collectionName);
      context.read<CollectionBloc>().add(LoadCollections());
      Navigator.pop(context); // go back to collection list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.collectionName),
        actions: [
          IconButton(onPressed: _addQuote, icon: const Icon(Icons.add)),
          IconButton(
              onPressed: _deleteCollection, icon: const Icon(Icons.delete)),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : quotes.isEmpty
          ? const Center(child: Text("No quotes in this collection"))
          : ListView.builder(
        itemCount: quotes.length,
        itemBuilder: (_, index) {
          final quote = quotes[index];
          return ListTile(
            title: Text(quote['text']),
            subtitle: Text("ID: ${quote['id']}"),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                await CollectionStorage.removeQuoteFromCollection(
                    collection: widget.collectionName,
                    quoteId: quote['id']);
                _loadQuotes();
                context
                    .read<CollectionBloc>()
                    .add(LoadCollections());
              },
            ),
          );
        },
      ),
    );
  }
}
