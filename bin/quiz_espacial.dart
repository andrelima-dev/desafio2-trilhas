import 'package:quiz_espacial/quiz_espacial.dart';

void main() {
  mostrarAbertura();

  String nome = lerNome();
  print('\nOlá, $nome! Prepare-se para a decolagem...');

  List<Pergunta> perguntas = bancoDePerguntas;
  int acertos = jogarQuiz(nome, perguntas);

  mostrarResultado(nome, acertos, perguntas.length);
}
