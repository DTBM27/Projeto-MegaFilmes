import 'package:flutter/material.dart';
import '../models/modelo_filme.dart';
import '../services/servico_filmes.dart';

class ProvedorFilmes extends ChangeNotifier {
  final ServicoFilmes _servico = ServicoFilmes();

  List<Filme> _listaFilmes = [];
  bool _estaCarregando = false;
  String _mensagemErro = '';

  int _paginaAtual = 1;

  List<Filme> get listaFilmes => _listaFilmes;
  bool get estaCarregando => _estaCarregando;
  String get mensagemErro => _mensagemErro;
  int get paginaAtual => _paginaAtual;

  Future<void> carregarFilmes() async {
    _estaCarregando = true;
    _mensagemErro = '';
    notifyListeners();

    try {
      _listaFilmes = await _servico.buscarFilmesPopulares(_paginaAtual);
    } catch (e) {
      _mensagemErro = 'Erro ao buscar filmes. Verifique sua conexão.';
    } finally {
      _estaCarregando = false;
      notifyListeners();
    }
  }

  void proximaPagina() {
    if (_paginaAtual < 3) {
      _paginaAtual++;
      carregarFilmes();
    }
  }

  void paginaAnterior() {
    if (_paginaAtual > 1) {
      _paginaAtual--;
      carregarFilmes();
    }
  }
}
