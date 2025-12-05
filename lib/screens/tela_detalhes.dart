import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/modelo_filme.dart';
import '../providers/provedor_favoritos.dart';
import '../providers/provedor_autenticacao.dart';

class TelaDetalhes extends StatelessWidget {
  final Filme filme;
  const TelaDetalhes({super.key, required this.filme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 400,
                  width: double.infinity,
                  child: Image.network(
                    filme.caminhoFundo,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: Colors.grey[900]),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFF121212).withOpacity(0.5),
                          const Color(0xFF121212),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 28,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 20,
                  child: Hero(
                    tag: 'poster_${filme.id}',
                    child: Container(
                      height: 150,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(color: Colors.black54, blurRadius: 10),
                        ],
                        image: DecorationImage(
                          image: NetworkImage(filme.caminhoImagem),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 130,
                  right: 20,
                  child: Text(
                    filme.titulo,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(color: Colors.black, blurRadius: 10)],
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 8),
                      Text(
                        "${filme.notaMedia.toStringAsFixed(1)} / 10",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Icon(Icons.calendar_month, color: Colors.white70),
                      const SizedBox(width: 8),
                      Text(
                        filme.dataLancamento.split('-')[0],
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Consumer<ProvedorFavoritos>(
                    builder: (context, provedorFav, _) {
                      final ehFavorito = provedorFav.ehFavorito(filme.id);
                      return SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            final usuario = context
                                .read<ProvedorAutenticacao>()
                                .usuarioAtual;
                            if (usuario != null) {
                              provedorFav.alternarFavorito(filme, usuario);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ehFavorito
                                ? Colors.grey[800]
                                : Colors.redAccent,
                            foregroundColor: Colors.white,
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          icon: Icon(
                            ehFavorito ? Icons.favorite : Icons.favorite_border,
                          ),
                          label: Text(
                            ehFavorito
                                ? "REMOVER DOS FAVORITOS"
                                : "ADICIONAR AOS FAVORITOS",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Sinopse",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    filme.sinopse.isNotEmpty ? filme.sinopse : "Sem descrição.",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
