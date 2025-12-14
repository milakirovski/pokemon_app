import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

class ApiService {
  Future<List<Pokemon>> loadPokemonList({required int n}) async {
    List<Pokemon> pokemonList = [];

    for (var i = 0; i < n; i++) {
      final id = i + 1;

      final detailResponse = await http.get(
        Uri.parse('https://pokeapi.co/api/v2/pokemon/$id'),
      );

      if (detailResponse.statusCode == 200) {
        final detailData = json.decode(detailResponse.body);
        pokemonList.add(Pokemon.fromJson(detailData));
      }
    }

    return pokemonList;
  }

  Future<Pokemon?> searchPokemonByName(String name) async {
    try {
      final response = await http.get(
        Uri.parse('https://pokeapi.co/api/v2/pokemon/${name.toLowerCase()}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Pokemon.fromJson(data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}

