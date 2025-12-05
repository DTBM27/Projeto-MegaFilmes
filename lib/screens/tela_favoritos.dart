import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/provedor_favoritos.dart';
import '../providers/provedor_autenticacao.dart';
import 'tela_detalhes.dart';

class TelaFavoritos extends StatefulWidget {
  const TelaFavoritos({super.key});

  @override
  State<TelaFavoritos> createState() => _TelaFavoritosState();
}

class _TelaFavoritosState extends State<TelaFavoritos> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final usuario = context.read<ProvedorAutenticacao>().usuarioAtual;
      if (usuario != null) {
        context.read<ProvedorFavoritos>().carregarFavoritos(usuario);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Favoritos'),
        backgroundColor: Colors.red[900],
      ),
      body: Consumer<ProvedorFavoritos>(
        builder: (context, provedor, child) {
          if (provedor.listaFavoritos.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    "Você ainda não tem favoritos.",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provedor.listaFavoritos.length,
            itemBuilder: (context, index) {
              final filme = provedor.listaFavoritos[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      filme.caminhoImagem,
                      width: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) =>
                          const Icon(Icons.movie),
                    ),
                  ),
                  title: Text(
                    filme.titulo,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(filme.notaMedia.toStringAsFixed(1)),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      final usuario = context
                          .read<ProvedorAutenticacao>()
                          .usuarioAtual;
                      if (usuario != null) {
                        provedor.alternarFavorito(filme, usuario);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Filme removido.")),
                        );
                      }
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TelaDetalhes(filme: filme),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
