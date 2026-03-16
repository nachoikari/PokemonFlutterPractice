import 'package:flutter/material.dart';
import 'package:pokemon_practice/Services/pokemon_service.dart';
import 'package:pokemon_practice/models/pokemon_list_item.dart';
import 'package:pokemon_practice/widgets/pokemon_grid.dart';

class SearchPokemonForm extends StatefulWidget {
  const SearchPokemonForm({super.key});

  @override
  State<SearchPokemonForm> createState() => _SearchPokemonState();
}

class _SearchPokemonState extends State<SearchPokemonForm> {
  final TextEditingController _pokemonController = TextEditingController();
  List<PokemonListItem> _pokemonList = [];

  @override
  void dispose() {
    // TODO: implement dispose
    _pokemonController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadPokemonPage();
  }

  Future<void> _loadPokemonPage() async {
    final page = await PokemonService.fetchPokemonPage(limit: 10, offset: 0);
    setState(() {
      _pokemonList = page.results;
    });
  }

  void handlePokemonTap(PokemonListItem pokemon) {
    print(pokemon.name);
  }

  void _searchPokemon() {
    final pokemonName = _pokemonController.text.trim();

    if (pokemonName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Ingrese el nombre del pokemon que desea buscar")));
      return;
    }
    setState(() {
      //futurePokemon = PokemonService.fetchPokemonByName(pokemonName);
    });
  }

  void controllButtomBar(int value, BuildContext context) {
    if (value == 0) {
      Navigator.pop(context);
    } else if (value == 1) {}
  }

  @override
  Widget build(BuildContext context) {
    return (Scaffold(
      body: Container(
        padding: EdgeInsets.all(50),
        child: Column(
          children: [
            TextField(
              controller: _pokemonController,
              decoration: const InputDecoration(hintText: "Nombre del pokemon que busca informacion", labelText: "Pokemon", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _searchPokemon, child: const Text("Buscar")),
            const SizedBox(height: 16),
            Expanded(
              child: PokemonGrid(pokemonList: _pokemonList, onPokemonTap: handlePokemonTap),
            ),
          ],
        ),
      ),
    ));
  }
}
