import 'package:flutter_restapi_amples_f25/data_models/anime_facts.dart';
import 'package:http/http.dart' as http;
/// Fetches a single AnimeFact payload.

Future<List<AnimeFacts>> fetchAnimeFacts() async {
  final uri = Uri.parse('https://ghibliapi.vercel.app/films');
  final resp = await http.get(uri);

  if (resp.statusCode != 200) {
    throw Exception('Anime API ${resp.statusCode}');
  }
  return animeFactsFromJson(resp.body);
}
