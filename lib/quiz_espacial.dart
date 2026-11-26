import 'dart:io';

import 'cores.dart';
import 'pergunta.dart';

export 'pergunta.dart';
export 'perguntas.dart';

// ============================================================
// Funções de validação (não usam o teclado, por isso são fáceis
// de testar).
// ============================================================

/// Recebe o que o jogador digitou e devolve a letra em maiúscula
/// ('A', 'B', 'C' ou 'D'). Se a entrada for inválida, devolve null.
String? normalizarResposta(String? entrada) {
  if (entrada == null) {
    return null;
  }
  String letra = entrada.trim().toUpperCase();
  if (letras.contains(letra)) {
    return letra;
  }
  return null;
}

/// Confere se a letra escolhida é a alternativa correta da pergunta.
bool respostaCorreta(Pergunta pergunta, String letra) {
  return pergunta.correta == letra;
}

/// Mensagem final que muda conforme o desempenho do jogador.
String mensagemFinal(String nome, int acertos, int total) {
  double porcentagem = acertos / total * 100;

  if (acertos == total) {
    return 'PERFEITO, $nome! Você é um(a) verdadeiro(a) Comandante da Frota '
        'Estelar!';
  } else if (porcentagem >= 70) {
    return 'Muito bem, $nome! Você está pronto(a) para pilotar uma nave.';
  } else if (porcentagem >= 40) {
    return 'Boa tentativa, $nome! Mais um pouco de treino e você chega às '
        'estrelas.';
  } else {
    return 'Houston, temos um problema, $nome! Que tal estudar o céu e '
        'tentar de novo?';
  }
}

// ============================================================
// Funções de entrada (leem o teclado com stdin.readLineSync()).
// ============================================================

/// Lê uma linha do teclado. Se a entrada acabar (Ctrl+Z / Ctrl+D),
/// encerra o programa com uma mensagem.
String lerLinha(String mensagem) {
  stdout.write(mensagem);
  String? entrada = stdin.readLineSync();
  if (entrada == null) {
    print('\nEntrada encerrada. Até a próxima missão!');
    exit(0);
  }
  // Remove um caractere invisível (BOM) que alguns terminais enviam.
  return entrada.replaceAll('﻿', '');
}

/// Pergunta o nome do jogador até que ele digite algo.
String lerNome() {
  String nome = lerLinha('Digite o seu nome, astronauta: ').trim();
  while (nome.isEmpty) {
    print(amarelo('O nome não pode ficar em branco.'));
    nome = lerLinha('Digite o seu nome, astronauta: ').trim();
  }
  return nome;
}

/// Lê a resposta e só aceita A, B, C ou D (maiúscula ou minúscula).
String lerResposta() {
  String? letra = normalizarResposta(lerLinha('Sua resposta: '));
  while (letra == null) {
    print(amarelo('Resposta inválida! Digite apenas A, B, C ou D.'));
    letra = normalizarResposta(lerLinha('Sua resposta: '));
  }
  return letra;
}

// ============================================================
// Funções do jogo
// ============================================================

void mostrarAbertura() {
  print(ciano(r'''
        *        .            *         .        *
   .        ___                     .
           /   \      QUIZ  MISSÃO  ESPACIAL       .
     *    | o o |   ============================
           \ ^ /       Teste seus conhecimentos
     .     /| |\         sobre o Universo!     *
          / | | \
   *       _| |_          .             .
  '''));
  print('Bem-vindo(a) a bordo! Responda às perguntas sobre astronomia');
  print('e descubra se você está pronto(a) para explorar o espaço.\n');
}

/// Mostra uma pergunta com as quatro alternativas.
void mostrarPergunta(int numero, int total, Pergunta pergunta) {
  print(negrito('\nPergunta $numero de $total'));
  print(pergunta.enunciado);
  for (int i = 0; i < pergunta.alternativas.length; i++) {
    print('  ${letras[i]}) ${pergunta.alternativas[i]}');
  }
}

/// Apresenta as perguntas, uma de cada vez, e devolve o número de acertos.
int jogarQuiz(String nome, List<Pergunta> perguntas) {
  int acertos = 0;

  for (int i = 0; i < perguntas.length; i++) {
    Pergunta pergunta = perguntas[i];
    mostrarPergunta(i + 1, perguntas.length, pergunta);

    String resposta = lerResposta();

    if (respostaCorreta(pergunta, resposta)) {
      acertos++;
      print(verde('Correto, $nome! Mandou bem!'));
    } else {
      print(vermelho('Errou! A resposta correta era '
          '${pergunta.correta}) ${pergunta.textoCorreto}.'));
    }
  }

  return acertos;
}

/// Mostra a pontuação final e a mensagem de desempenho.
void mostrarResultado(String nome, int acertos, int total) {
  print(ciano('\n========================================'));
  print(negrito('RESULTADO DA MISSÃO'));
  print('Você acertou $acertos de $total perguntas.');
  print(mensagemFinal(nome, acertos, total));
  print(ciano('========================================'));
}
