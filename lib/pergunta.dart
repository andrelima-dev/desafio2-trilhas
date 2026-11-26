/// Representa uma pergunta do quiz.
///
/// Cada pergunta tem um enunciado, quatro alternativas (A, B, C e D),
/// a letra da alternativa correta e um nível de dificuldade.
class Pergunta {
  final String enunciado;
  final List<String> alternativas;
  final String correta;
  final String nivel;

  Pergunta({
    required this.enunciado,
    required this.alternativas,
    required this.correta,
    required this.nivel,
  });

  /// Devolve o texto da alternativa correta (ex.: "Mercúrio").
  String get textoCorreto {
    int indice = letras.indexOf(correta);
    return alternativas[indice];
  }
}

/// Letras usadas para as alternativas, na ordem.
const List<String> letras = ['A', 'B', 'C', 'D'];
