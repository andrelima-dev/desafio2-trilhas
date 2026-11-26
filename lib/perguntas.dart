import 'pergunta.dart';

/// Banco de perguntas do quiz, guardado em uma lista.
/// São 5 perguntas para cada nível: fácil, médio e difícil.
final List<Pergunta> bancoDePerguntas = [
  // ---------- NÍVEL FÁCIL ----------
  Pergunta(
    enunciado: 'Qual é o planeta mais próximo do Sol?',
    alternativas: ['Vênus', 'Mercúrio', 'Marte', 'Terra'],
    correta: 'B',
    nivel: 'facil',
  ),
  Pergunta(
    enunciado: 'Qual é o maior planeta do Sistema Solar?',
    alternativas: ['Saturno', 'Netuno', 'Júpiter', 'Terra'],
    correta: 'C',
    nivel: 'facil',
  ),
  Pergunta(
    enunciado: 'Qual planeta é conhecido como "Planeta Vermelho"?',
    alternativas: ['Marte', 'Júpiter', 'Vênus', 'Mercúrio'],
    correta: 'A',
    nivel: 'facil',
  ),
  Pergunta(
    enunciado: 'Como se chama o satélite natural da Terra?',
    alternativas: ['Titã', 'Europa', 'Fobos', 'Lua'],
    correta: 'D',
    nivel: 'facil',
  ),
  Pergunta(
    enunciado: 'O Sol é...',
    alternativas: ['um planeta', 'uma estrela', 'um cometa', 'uma galáxia'],
    correta: 'B',
    nivel: 'facil',
  ),

  // ---------- NÍVEL MÉDIO ----------
  Pergunta(
    enunciado: 'Quantos planetas existem no Sistema Solar?',
    alternativas: ['7', '9', '8', '10'],
    correta: 'C',
    nivel: 'medio',
  ),
  Pergunta(
    enunciado: 'Qual é o nome da galáxia onde fica o Sistema Solar?',
    alternativas: ['Andrômeda', 'Via Láctea', 'Triângulo', 'Sombrero'],
    correta: 'B',
    nivel: 'medio',
  ),
  Pergunta(
    enunciado: 'Quem foi o primeiro ser humano a pisar na Lua, em 1969?',
    alternativas: [
      'Yuri Gagarin',
      'Buzz Aldrin',
      'Neil Armstrong',
      'Michael Collins',
    ],
    correta: 'C',
    nivel: 'medio',
  ),
  Pergunta(
    enunciado: 'Qual planeta é famoso por seus grandes anéis visíveis?',
    alternativas: ['Saturno', 'Marte', 'Mercúrio', 'Vênus'],
    correta: 'A',
    nivel: 'medio',
  ),
  Pergunta(
    enunciado: 'Qual é o planeta mais quente do Sistema Solar?',
    alternativas: ['Mercúrio', 'Vênus', 'Marte', 'Júpiter'],
    correta: 'B',
    nivel: 'medio',
  ),

  // ---------- NÍVEL DIFÍCIL ----------
  Pergunta(
    enunciado:
        'Quanto tempo, aproximadamente, a luz do Sol leva para '
        'chegar à Terra?',
    alternativas: ['8 segundos', '8 minutos', '8 horas', '8 dias'],
    correta: 'B',
    nivel: 'dificil',
  ),
  Pergunta(
    enunciado: 'Qual é a maior lua do Sistema Solar?',
    alternativas: ['Titã', 'Lua', 'Ganimedes', 'Calisto'],
    correta: 'C',
    nivel: 'dificil',
  ),
  Pergunta(
    enunciado: 'Quem foi o primeiro ser humano a ir ao espaço, em 1961?',
    alternativas: [
      'Neil Armstrong',
      'Yuri Gagarin',
      'Valentina Tereshkova',
      'Alan Shepard',
    ],
    correta: 'B',
    nivel: 'dificil',
  ),
  Pergunta(
    enunciado:
        'Qual é o nome do gigantesco vulcão de Marte, um dos maiores '
        'do Sistema Solar?',
    alternativas: ['Monte Olimpo', 'Monte Everest', 'Mauna Kea', 'Monte Etna'],
    correta: 'A',
    nivel: 'dificil',
  ),
  Pergunta(
    enunciado: 'Quem foi o primeiro astronauta brasileiro a ir ao espaço?',
    alternativas: [
      'Marcos Pontes',
      'Ayrton Senna',
      'Santos Dumont',
      'Oscar Schmidt',
    ],
    correta: 'A',
    nivel: 'dificil',
  ),
];
