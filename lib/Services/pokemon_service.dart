import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pokemon_practice/models/pokemon.dart';
import 'package:pokemon_practice/models/pokemon_page.dart';

class PokemonService {
  static const String baseURL = "https://pokeapi.co/api/v2/";

  static Future<PokemonPage> fetchPokemonPage({int limit = 10, int offset = 0}) async {
    final url = Uri.parse("$baseURL/pokemon?limit=$limit&offset=$offset");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return PokemonPage.fromJson(data);
    }
    throw Exception("Failed to load page");
  }

  static Future<Pokemon> fetchPokemonByName(String name) async {
    final url = Uri.parse("$baseURL/pokemon/${name.toLowerCase()}");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Pokemon.fromJson(data);
    } else {
      throw Exception("Pokemon not found");
    }
  }

  static Future<Pokemon> fetchPokemonByURL(String url) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Pokemon.fromJson(data);
    } else {
      throw Exception("Pokemon not found");
    }
  }
}
