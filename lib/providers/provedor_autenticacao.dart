import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Gerência de Estado e Login Local
class ProvedorAutenticacao extends ChangeNotifier {
  bool _estaLogado = false;
  String? _usuarioAtual;

  bool get estaLogado => _estaLogado;
  String? get usuarioAtual => _usuarioAtual;

  Future<bool> tentarLogar(String usuario, String senha) async {
    var caixaUsuarios = Hive.box('users');

    if (caixaUsuarios.containsKey(usuario)) {
      String senhaSalva = caixaUsuarios.get(usuario);

      if (senha == senhaSalva) {
        _estaLogado = true;
        _usuarioAtual = usuario;
        notifyListeners();
        return true;
      }
    }

    return false;
  }

  Future<void> cadastrarUsuario(String usuario, String senha) async {
    var caixaUsuarios = Hive.box('users');
    await caixaUsuarios.put(usuario, senha);
  }

  void deslogar() {
    _estaLogado = false;
    _usuarioAtual = null;
    notifyListeners();
  }
}
