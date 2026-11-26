import 'package:quiz_espacial/quiz_espacial.dart';
import 'package:test/test.dart';

void main() {
  group('Banco de perguntas', () {
    test('tem pelo menos 5 perguntas', () {
      expect(bancoDePerguntas.length, greaterThanOrEqualTo(5));
    });

    test('toda pergunta tem 4 alternativas e uma letra correta válida', () {
      for (Pergunta p in bancoDePerguntas) {
        expect(p.alternativas.length, 4, reason: p.enunciado);
        expect(letras.contains(p.correta), isTrue, reason: p.enunciado);
      }
    });

    test('cada nível tem 5 perguntas e o misto tem todas', () {
      expect(perguntasDoNivel('facil').length, 5);
      expect(perguntasDoNivel('medio').length, 5);
      expect(perguntasDoNivel('dificil').length, 5);
      expect(perguntasDoNivel('misto').length, bancoDePerguntas.length);
    });

    test('embaralhar a lista do nível não altera o banco original', () {
      String primeira = bancoDePerguntas.first.enunciado;
      for (int i = 0; i < 10; i++) {
        perguntasDoNivel('misto').shuffle();
      }
      expect(bancoDePerguntas.first.enunciado, primeira);
    });
  });

  group('Validação da resposta', () {
    test('aceita maiúsculas e minúsculas', () {
      expect(normalizarResposta('A'), 'A');
      expect(normalizarResposta('a'), 'A');
      expect(normalizarResposta(' d '), 'D');
    });

    test('rejeita entradas inválidas e vazias', () {
      expect(normalizarResposta(''), isNull);
      expect(normalizarResposta('   '), isNull);
      expect(normalizarResposta('E'), isNull);
      expect(normalizarResposta('AB'), isNull);
      expect(normalizarResposta('1'), isNull);
      expect(normalizarResposta(null), isNull);
    });

    test('identifica resposta certa e errada', () {
      Pergunta p = bancoDePerguntas.first; // Mercúrio = B
      expect(respostaCorreta(p, 'B'), isTrue);
      expect(respostaCorreta(p, 'A'), isFalse);
      expect(p.textoCorreto, 'Mercúrio');
    });
  });

  group('Menus', () {
    test('nível', () {
      expect(normalizarNivel('1'), 'facil');
      expect(normalizarNivel('4'), 'misto');
      expect(normalizarNivel('5'), isNull);
      expect(normalizarNivel(''), isNull);
    });

    test('jogar novamente', () {
      expect(normalizarSimNao('S'), isTrue);
      expect(normalizarSimNao('não'), isFalse);
      expect(normalizarSimNao('talvez'), isNull);
    });
  });

  group('Mensagem final', () {
    test('muda conforme o desempenho', () {
      expect(mensagemFinal('Ana', 5, 5), contains('PERFEITO'));
      expect(mensagemFinal('Ana', 4, 5), contains('Muito bem'));
      expect(mensagemFinal('Ana', 2, 5), contains('Boa tentativa'));
      expect(mensagemFinal('Ana', 0, 5), contains('Houston'));
    });
  });

  group('Ranking', () {
    test('ordena pela porcentagem e depois pelos acertos', () {
      List<Resultado> ranking = [
        Resultado('Bia', 2, 5, 'Fácil'),
        Resultado('Caio', 5, 5, 'Médio'),
        Resultado('Ana', 15, 15, 'Misto'),
      ];
      ordenarRanking(ranking);
      expect(ranking.map((r) => r.nome).toList(), ['Ana', 'Caio', 'Bia']);
    });

    test('salva e lê uma linha, trocando ";" do nome', () {
      String linha = Resultado('Lu;a', 3, 5, 'Fácil').paraLinha();
      Resultado? lido = Resultado.daLinha(linha);
      expect(lido!.nome, 'Lu,a');
      expect(lido.acertos, 3);
      expect(Resultado.daLinha('linha;quebrada'), isNull);
    });
  });
}
