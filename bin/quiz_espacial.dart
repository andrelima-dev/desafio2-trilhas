import 'package:quiz_espacial/quiz_espacial.dart';

void main() {
  mostrarAbertura();

  String nome = lerNome();
  print('\nOlá, $nome! Prepare-se para a decolagem...');

  bool jogar = true;
  while (jogar) {
    String nivel = escolherNivel();

    // Pega as perguntas do nível e embaralha a ordem.
    List<Pergunta> perguntas = perguntasDoNivel(nivel);
    perguntas.shuffle();

    print('\nMissão nível ${nomeDoNivel(nivel)} iniciada. Boa sorte, $nome!');
    int acertos = jogarQuiz(nome, perguntas);

    mostrarResultado(nome, acertos, perguntas.length);

    // Salva a partida e mostra o ranking atualizado.
    Resultado resultado = Resultado(
      nome,
      acertos,
      perguntas.length,
      nomeDoNivel(nivel),
    );
    salvarResultado(resultado);
    mostrarRanking(carregarRanking());

    jogar = querJogarNovamente();
  }

  print('\nObrigado por jogar, $nome! Até a próxima missão.');
}
