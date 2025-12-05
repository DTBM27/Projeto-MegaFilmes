class Filme {
  final int id;
  final String titulo;
  final String sinopse;
  final String caminhoImagem;
  final String caminhoFundo;
  final double notaMedia;
  final String dataLancamento;

  Filme({
    required this.id,
    required this.titulo,
    required this.sinopse,
    required this.caminhoImagem,
    required this.caminhoFundo,
    required this.notaMedia,
    required this.dataLancamento,
  });

  factory Filme.doJson(Map<String, dynamic> json) {
    return Filme(
      id: json['id'] ?? 0,
      titulo: json['title'] ?? '',
      sinopse: json['overview'] ?? '',
      caminhoImagem: json['poster_path'] != null
          ? (json['poster_path'].toString().startsWith('http')
                ? json['poster_path']
                : 'https://image.tmdb.org/t/p/w500${json['poster_path']}')
          : 'https://via.placeholder.com/500x750',
      caminhoFundo: json['backdrop_path'] != null
          ? (json['backdrop_path'].toString().startsWith('http')
                ? json['backdrop_path']
                : 'https://image.tmdb.org/t/p/original${json['backdrop_path']}')
          : 'https://via.placeholder.com/1280x720',
      notaMedia: (json['vote_average'] ?? 0).toDouble(),
      dataLancamento: json['release_date'] ?? '0000-00-00',
    );
  }

  Map<String, dynamic> paraMapa() {
    return {
      'id': id,
      'title': titulo,
      'overview': sinopse,
      'poster_path': caminhoImagem,
      'backdrop_path': caminhoFundo,
      'vote_average': notaMedia,
      'release_date': dataLancamento,
    };
  }
}
