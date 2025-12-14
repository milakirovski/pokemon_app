import 'package:flutter/material.dart';
import 'package:pokemon_app/screens/profile.dart';

import '../models/pokemon_model.dart';
import '../services/api_service.dart';
import '../widgets/pokemon_grid.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // final List<Pokemon> pokemon = List.generate(8, (index) {
  //   return Pokemon(
  //     id: index + 1,
  //     name: "Pokemon ${index + 1}",
  //     img:
  //     "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png",
  //   );
  // });

  late final List<Pokemon> _pokemon;
  List<Pokemon> _filteredPokemon = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String _searchQuery = '';
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadPokemonList(n: 20);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(onPressed: () =>
              Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) => ProfilePage())),
              icon: Icon(Icons.person_outline, color: Colors.red.shade700))
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search Pokemon by name...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                      _filterPokemon(value);
                    },
                  ),
                ),
                Expanded(
                  child: _filteredPokemon.isEmpty && _searchQuery.isNotEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.search_off, size: 64, color: Colors.grey),
                              const SizedBox(height: 16),
                              const Text(
                                'No Pokemon found',
                                style: TextStyle(fontSize: 18, color: Colors.grey),
                              ),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: _isSearching
                                    ? null
                                    : () async {
                                        await _searchPokemonByName(_searchQuery);
                                      },
                                child: _isSearching
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      )
                                    : const Text('Search in API'),
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: PokemonGrid(pokemon: _filteredPokemon),
                        ),
                ),
              ],
            ),
    );
  }

  void _loadPokemonList({required int n}) async {
    final pokemonList = await _apiService.loadPokemonList(n: n);

    setState(() {
      _pokemon = pokemonList;
      _filteredPokemon = pokemonList;
      _isLoading = false;
    });
  }

  void _filterPokemon(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredPokemon = _pokemon;
      } else {
        _filteredPokemon = _pokemon
            .where((pokemon) =>
                pokemon.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  Future<void> _searchPokemonByName(String name) async {
    if (name.isEmpty) return;

    setState(() {
      _isSearching = true;
    });

    final pokemon = await _apiService.searchPokemonByName(name);

    setState(() {
      _isSearching = false;
      if (pokemon != null) {
        _filteredPokemon = [pokemon];
      } else {
        _filteredPokemon = [];
      }
    });
  }
}
