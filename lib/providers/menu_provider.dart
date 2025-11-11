import 'dart:convert';
import 'package:flutter/services.dart';

class MenuProvider {
  Future<List<dynamic>> carregarDades() async {
    try {
      final String jsonString = await rootBundle.loadString('data/menu_opts.json');
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      return jsonMap['rutes'] ?? [];
    } catch (e) {
      print("ERROR carregant JSON: $e");
      return [];
    }
  }
}

final menuProvider = MenuProvider();