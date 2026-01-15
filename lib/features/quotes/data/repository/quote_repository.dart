import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/quote_model.dart';

class QuoteRepository {
  final SupabaseClient client;

  QuoteRepository(this.client);

  Future<List<Quote>> fetchQuotes(
      int page,
      int limit, {
        String? category,
        String? search,
        String? author,
      }) async {
    final from = page * limit;
    final to = from + limit - 1;

    // 👇 IMPORTANT: keep this as FilterBuilder
    var query = client.from('quotes').select();

    // 🏷 Category filter
    if (category != null && category != "All") {
      query = query.eq('category', category);
    }

    // 🔍 Search by quote text
    if (search != null && search.isNotEmpty) {
      query = query.ilike('quote', '%$search%'); // column name
    }

    // ✍️ Filter by author
    if (author != null && author.isNotEmpty) {
      query = query.ilike('author', '%$author%');
    }

    // 📄 Pagination LAST
    final res = await query.range(from, to);

    return (res as List)
        .map((e) => Quote.fromJson(e))
        .toList();
  }

  static Future<File> createImage(GlobalKey key) async {
    final boundary = key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    final dir = await getTemporaryDirectory();
    final file = File("${dir.path}/quote.png");
    await file.writeAsBytes(bytes);

    return file;
  }
}
