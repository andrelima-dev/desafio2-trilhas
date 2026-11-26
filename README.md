# 🚀 Quiz Missão Espacial

Jogo de perguntas e respostas sobre **astronomia**, feito em **Dart** para rodar no terminal.

- **Integrantes:** _[Nome do integrante 1]_ e _[Nome do integrante 2]_
- **Trilha:** _[Nome da trilha]_
- **Desafio:** Desafio 2 — Fazendo meu Quiz com Dart

---

## Sobre o quiz

O **Quiz Missão Espacial** convida o jogador a embarcar em uma missão e testar o que sabe sobre o
Sistema Solar, as estrelas e a história da exploração espacial. O tema foi escolhido porque o
espaço é um assunto curioso, cheio de fatos surpreendentes e fácil de conferir.

São **15 perguntas** divididas em três níveis, cada uma com quatro alternativas (A, B, C e D) e
apenas uma correta.

### Exemplo de pergunta

```
Pergunta 1 de 5
Qual é o planeta mais próximo do Sol?
  A) Vênus
  B) Mercúrio
  C) Marte
  D) Terra
Sua resposta: b
Correto, Ana! Mandou bem!
```

Se o jogador errar, o jogo mostra a alternativa correta:

```
Sua resposta: a
Errou! A resposta correta era C) Júpiter.
```

---

## Como jogar

Pré-requisito: ter o [Dart SDK](https://dart.dev/get-dart) instalado.

```bash
cd quiz_espacial
dart run
```

1. Digite o seu nome.
2. Escolha o nível: `1` Fácil, `2` Médio, `3` Difícil ou `4` Misto (todas as perguntas).
3. Responda cada pergunta com `A`, `B`, `C` ou `D` (maiúscula ou minúscula).
4. No final, veja a pontuação (ex.: **4 de 5 perguntas corretas**), a mensagem de desempenho e o ranking.
5. Escolha se quer jogar novamente (`s`/`n`).

### Mensagens finais

| Desempenho        | Mensagem                                              |
| ----------------- | ----------------------------------------------------- |
| 100%              | "PERFEITO! Você é um(a) verdadeiro(a) Comandante..."  |
| 70% ou mais       | "Muito bem! Você está pronto(a) para pilotar uma nave." |
| 40% ou mais       | "Boa tentativa! Mais um pouco de treino..."           |
| menos de 40%      | "Houston, temos um problema!..."                      |

---

## Funcionalidades

**Obrigatórias**

- Nome do quiz e mensagem de boas-vindas.
- Identificação do jogador pelo nome, usado nas mensagens.
- Perguntas guardadas em uma **lista** e apresentadas com um laço **`for`**, uma de cada vez.
- Respostas lidas com `stdin.readLineSync()`.
- Aceita letras maiúsculas e minúsculas (`A` ou `a`).
- Pede uma nova resposta quando o jogador digita algo inválido ou aperta Enter sem responder.
- Mostra se acertou ou errou e, no erro, qual era a alternativa correta.
- Pontuação final e mensagem que muda conforme o desempenho.

**Extras**

- ✅ Ordem das perguntas embaralhada a cada partida (`shuffle()`).
- ✅ Opção de jogar novamente.
- ✅ Três níveis de dificuldade + modo misto.
- ✅ Ranking dos 5 melhores, salvo no arquivo `ranking.txt` (continua entre uma execução e outra).
- ✅ Textos coloridos no terminal (verde para acerto, vermelho para erro).
- ✅ Testes automatizados (`dart test`).

---

## Organização do código

Projeto criado com `dart create`, mantendo a estrutura gerada:

```
quiz_espacial/
├── bin/
│   └── quiz_espacial.dart   # Programa principal (fluxo do jogo)
├── lib/
│   ├── pergunta.dart        # Classe Pergunta
│   ├── perguntas.dart       # Lista com as 15 perguntas
│   ├── quiz_espacial.dart   # Funções: validação, leitura do teclado, rodada do quiz
│   ├── ranking.dart         # Ranking: salvar, carregar, ordenar e mostrar
│   └── cores.dart           # Cores no terminal
├── test/
│   └── quiz_espacial_test.dart
├── pubspec.yaml
└── README.md
```

Conceitos de Dart usados: **listas**, **laços `for` e `while`**, **condicionais `if/else` e
`switch`**, **funções**, **classes**, **null safety** (`String?`) e leitura/escrita de arquivo
(`dart:io`).

---

## Testes realizados

Rodamos o quiz várias vezes e conferimos:

- [x] Todas as perguntas e alternativas aparecem corretamente.
- [x] Respostas certas e erradas são identificadas.
- [x] No erro, aparece a alternativa correta.
- [x] `A` e `a` são aceitas.
- [x] Letras como `x`, números e Enter vazio pedem nova resposta.
- [x] A pontuação final bate com a quantidade de acertos.
- [x] O ranking salva e ordena os resultados.

Também existem testes automatizados para as funções de validação, mensagem final e ranking:

```bash
dart test
```

---

## Uso de Inteligência Artificial

_[Revisem e ajustem este texto para contar com as palavras de vocês como foi o processo.]_

Usamos o assistente de IA **Claude** (Anthropic) durante o desenvolvimento.

- **Como ajudou:** sugeriu a organização do projeto em arquivos na pasta `lib`, ajudou a escrever
  as funções de validação das respostas, o ranking salvo em arquivo e os testes automatizados.
- **O que adaptamos:** _[ex.: escolhemos o tema, revisamos/trocamos perguntas, mudamos as
  mensagens, ajustamos os níveis...]_
- **Como verificamos:** conferimos as respostas das perguntas em fontes confiáveis, jogamos o quiz
  várias vezes testando respostas certas, erradas, minúsculas, inválidas e Enter vazio, e rodamos
  `dart analyze` e `dart test` sem erros.
