import 'dart:io';

// Funções para deixar o texto colorido no terminal.
// Se o terminal não aceitar cores, o texto aparece normal.

String _pintar(String texto, String codigo) {
  if (stdout.supportsAnsiEscapes) {
    return '\x1B[${codigo}m$texto\x1B[0m';
  }
  return texto;
}

String verde(String texto) => _pintar(texto, '32');
String vermelho(String texto) => _pintar(texto, '31');
String amarelo(String texto) => _pintar(texto, '33');
String ciano(String texto) => _pintar(texto, '36');
String negrito(String texto) => _pintar(texto, '1');
