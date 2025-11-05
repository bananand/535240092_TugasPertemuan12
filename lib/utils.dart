import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'models/pokemon_card.dart';
import 'models/pokemon_detail.dart';

Future<List<PokemonCard>> fetchPokemonData() async {
  final response = await http.Client()
      .get(Uri.parse('https://api.tcgdex.net/v2/en/sets/sv03.5'));

  // Parsing the JSON in the background using compute()
  // to avoid app freeze while processing
  // See https://docs.flutter.dev/cookbook/networking/background-parsing
  return compute(
    parsePokemonCards,
    response.body,
  );
}

Future<PokemonDetail> fetchPokemonDetail(String id) async {
  final response =
      await http.get(Uri.parse('https://api.tcgdex.net/v2/en/cards/swsh3/${id}'));

  if (response.statusCode == 200) {
    final parsed = jsonDecode(response.body) as Map<String, dynamic>;
    return PokemonDetail.fromJson(parsed);
  } else {
    throw Exception('Failed to load Pokémon detail');
  }
}


List<PokemonCard> parsePokemonCards(String responseBody) {
  final parsed = jsonDecode(responseBody) as Map<String, dynamic>;

  return parsed['cards']
      .map<PokemonCard>((json) => PokemonCard.fromJson(json))
      .toList();
}
