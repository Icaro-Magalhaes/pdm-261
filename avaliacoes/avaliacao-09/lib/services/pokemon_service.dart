import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokemonService {
  static const String baseUrl =
      'https://pokeapi.co/api/v2/pokemon';

  Future<List<Pokemon>> fetchPokemon({
    int offset = 0,
    int limit = 20,
  }) async {
    final url = Uri.parse(
      '$baseUrl?offset=$offset&limit=$limit',
    );

    final response = await http
        .get(url)
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results
          .map((item) => Pokemon.fromJson(item))
          .toList();
    } else {
      throw Exception(
        'Não foi possível carregar os Pokémon.',
      );
    }
  }
}
