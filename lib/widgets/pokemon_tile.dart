import 'package:flutter/material.dart';
import 'package:pokemon_practice/models/pokemon_list_item.dart';

class PokemonTile extends StatelessWidget {
  final PokemonListItem pokemon;
  final VoidCallback onTap;

  const PokemonTile({super.key, required this.pokemon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Center(child: Text(pokemon.name, style: const TextStyle(fontSize: 20))),
      ),
    );
  }
}
