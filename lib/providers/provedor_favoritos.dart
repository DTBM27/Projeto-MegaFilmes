import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/modelo_filme.dart';

// Gerência de Estado e Sistema de Favoritos (com Hive)
class ProvedorFavoritos extends ChangeNotifier {
  List<Filme> _listaFavoritos = [];
  List<Filme> get listaFavoritos => _listaFavoritos;

  void carregarFavoritos(String nomeUsuario) {
    var caixa = Hive.box('favoritos');

    if (!caixa.containsKey(nomeUsuario)) {
      _listaFavoritos = [];
      notifyListeners();
      return;
    }

    try {
      final dadosBrutos = caixa.get(nomeUsuario);

      if (dadosBrutos is List) {
        _listaFavoritos = dadosBrutos.map((item) {
          final mapaTemporario = Map<dynamic, dynamic>.from(item as Map);
          final mapaTipado = mapaTemporario.map(
            (key, value) => MapEntry(key.toString(), value),
          );

          return Filme.doJson(mapaTipado);
        }).toList();
      }
    } catch (e) {
      _listaFavoritos = [];
    }

    notifyListeners();
  }

  Future<void> alternarFavorito(Filme filme, String nomeUsuario) async {
    var caixa = Hive.box('favoritos');

    final index = _listaFavoritos.indexWhere((item) => item.id == filme.id);

    if (index >= 0) {
      _listaFavoritos.removeAt(index);
    } else {
      _listaFavoritos.add(filme);
    }

    notifyListeners();

    try {
      final listaParaSalvar = _listaFavoritos.map((f) => f.paraMapa()).toList();
      await caixa.put(nomeUsuario, listaParaSalvar);
    } catch (e) {}
  }

  bool ehFavorito(int idFilme) {
    return _listaFavoritos.any((filme) => filme.id == idFilme);
  }
}
