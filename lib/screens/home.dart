import 'package:flutter/material.dart';
import 'package:pokemon_practice/screens/search_pokemon.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pokemon API"), backgroundColor: Colors.amber),
      body: Center(
        child: Container(
          height: 800,
          width: 800,
          decoration: BoxDecoration(color: Colors.lightBlue, borderRadius: BorderRadius.circular(100)),
          alignment: Alignment.center,
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 80,
            mainAxisSpacing: 80,
            children: <Widget>[
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SearchPokemon()));
                },
                child: Text("Buscar Pokemon"),
              ),
              //ElevatedButton(onPressed: onPressed, child: Text("Ver pokemones por region")),
              //ElevatedButton(onPressed: onPressed, child: Text("Ver juegos de pokemon")),
              //ElevatedButton(onPressed: onPressed, child: Text("Sin definir")),
            ],
          ),
        ),
      ),
    );
  }
}
