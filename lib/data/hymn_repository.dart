import 'dart:convert';
import 'package:flutter/services.dart';
import 'hymn_model.dart';

class HymnRepository {
  Future<List<Hymn>> loadHymns(String languageCode) async {
    // Example: assets/hymns/hymns_en.json
    final String path = 'assets/hymns/hymns_$languageCode.json';

    final String jsonString = await rootBundle.loadString(path);
    final List<dynamic> jsonData = json.decode(jsonString);

    return jsonData.map((item) => Hymn.fromJson(item)).toList();
  }
}
