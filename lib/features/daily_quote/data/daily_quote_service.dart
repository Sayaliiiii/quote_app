import 'package:flutter/cupertino.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DailyQuoteService {
  static final supabase = Supabase.instance.client;

  static Future<Map<String, dynamic>?> getTodayQuote() async {
    final today = DateTime.now().toUtc();
    final dateStr = "${today.year}-${today.month.toString().padLeft(2,'0')}-${today.day.toString().padLeft(2,'0')}";

    debugPrint("DailyQuoteService: Today dateStr = $dateStr");
    final allQuotes = await supabase.from("daily_quotes").select("date, quotes(quote,author)").limit(10);
    debugPrint("All quotes: $allQuotes");

    final res = await supabase
        .from("daily_quotes")
        .select("quotes(quote,author)")
        .order("date", ascending: false)
        .limit(1)
        .maybeSingle();


    debugPrint("DailyQuoteService: Supabase response = $res");

    if (res == null || res["quotes"] == null) {
      debugPrint("DailyQuoteService: No quote found for today");
      return null;
    }

    debugPrint("DailyQuoteService: Quote found: ${res["quotes"]}");
    return Map<String, dynamic>.from(res["quotes"]);
  }
}
