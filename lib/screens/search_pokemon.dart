import 'package:flutter/material.dart';
import 'package:pokemon_practice/widgets/search_pokemon_form.dart';

class SearchPokemon extends StatelessWidget {
  const SearchPokemon();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pokemon API", textAlign: TextAlign.right),
        backgroundColor: Colors.amber,
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.black),
            backgroundColor: Colors.amber,
            label: "Home botton",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.black),
            backgroundColor: Colors.amber,
            label: "Setting Bottom",
          ),
        ],
        onTap: (value) => controllBottomBar(value, context),
      ),
      body: const  SearchPokemonForm(),
    );
  }
}

void controllBottomBar(int value, BuildContext context) {
  if (value == 0) {
    Navigator.pop(context);
  }
}
