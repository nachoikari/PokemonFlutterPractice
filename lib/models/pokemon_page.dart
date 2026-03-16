import 'package:pokemon_practice/models/pokemon_list_item.dart';

class PokemonPage {
  final int count;
  final String? next;
  final String? previous;
  final List<PokemonListItem> results;

  PokemonPage({required this.count, required this.next, required this.previous, required this.results});

  factory PokemonPage.fromJson(Map<String, dynamic> json) {
    return PokemonPage(
      count: json['count'],
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List).map((item) => PokemonListItem.fromJson(item)).toList(),
    );
  }
}
