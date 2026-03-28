import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import '../models/modelo_filme.dart';

class ServicoFilmes {
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  Future<List<Filme>> buscarFilmesPopulares(int pagina) async {
    final chaveApi = dotenv.env['TMDB_API_KEY'] ?? '';
    final Uri url = Uri.parse(
      '$_baseUrl/movie/popular?api_key=$chaveApi&language=pt-BR&page=$pagina',
    );

    try {
      final resposta = await http.get(url);

      if (resposta.statusCode == 200) {
        final Map<String, dynamic> dadosMap = json.decode(resposta.body);

        if (dadosMap.containsKey('results')) {
          final List<dynamic> listaBruta = dadosMap['results'];
          return listaBruta.map((item) => Filme.doJson(item)).toList();
        } else {
          throw Exception('Resposta da API não contém a chave "results".');
        }
      } else {
        throw Exception('Erro na API: ${resposta.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
