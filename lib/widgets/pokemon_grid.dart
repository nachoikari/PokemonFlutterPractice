import 'package:flutter/material.dart';
import 'package:pokemon_practice/models/pokemon_list_item.dart';
import 'package:pokemon_practice/widgets/pokemon_tile.dart';

class PokemonGrid extends StatelessWidget {
  final List<PokemonListItem> pokemonList;
  final void Function(PokemonListItem pokemon) onPokemonTap;

  const PokemonGrid({super.key, required this.onPokemonTap, required this.pokemonList});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: pokemonList.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16),
      
      itemBuilder: (context, index) {
        final pokemon = pokemonList[index];

        return PokemonTile(pokemon: pokemon, onTap: () => onPokemonTap(pokemon));
      },
    );
  }
}
