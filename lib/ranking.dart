import 'dart:io';

import 'cores.dart';

/// Um resultado de partida, usado no ranking.
class Resultado {
  final String nome;
  final int acertos;
  final int total;
  final String nivel;

  Resultado(this.nome, this.acertos, this.total, this.nivel);

  double get porcentagem => acertos / total * 100;

  /// Transforma o resultado em uma linha de texto para salvar no arquivo.
  /// O ";" separa os campos, então ele é trocado por "," no nome.
  String paraLinha() =>
      '${nome.replaceAll(';', ',')};$acertos;$total;$nivel';

  /// Lê uma linha do arquivo. Devolve null se a linha estiver com defeito.
  static Resultado? daLinha(String linha) {
    List<String> partes = linha.split(';');
    if (partes.length != 4) {
      return null;
    }
    int? acertos = int.tryParse(partes[1]);
    int? total = int.tryParse(partes[2]);
    if (acertos == null || total == null || total == 0) {
      return null;
    }
    return Resultado(partes[0], acertos, total, partes[3]);
  }
}

/// Arquivo onde o ranking fica guardado entre uma execução e outra.
const String arquivoRanking = 'ranking.txt';

/// Ordena do melhor para o pior: primeiro pela porcentagem de acertos,
/// depois pela quantidade de acertos (quem acertou 15 de 15 fica acima
/// de quem acertou 5 de 5).
void ordenarRanking(List<Resultado> ranking) {
  ranking.sort((a, b) {
    int comparacao = b.porcentagem.compareTo(a.porcentagem);
    if (comparacao != 0) {
      return comparacao;
    }
    return b.acertos.compareTo(a.acertos);
  });
}

/// Carrega o ranking salvo. Se o arquivo não existir, começa vazio.
List<Resultado> carregarRanking() {
  List<Resultado> ranking = [];
  File arquivo = File(arquivoRanking);
  if (!arquivo.existsSync()) {
    return ranking;
  }
  try {
    for (String linha in arquivo.readAsLinesSync()) {
      Resultado? resultado = Resultado.daLinha(linha);
      if (resultado != null) {
        ranking.add(resultado);
      }
    }
  } catch (e) {
    print(amarelo('Não foi possível ler o ranking salvo.'));
  }
  return ranking;
}

/// Adiciona um novo resultado ao arquivo do ranking.
void salvarResultado(Resultado resultado) {
  try {
    File(arquivoRanking).writeAsStringSync(
      '${resultado.paraLinha()}\n',
      mode: FileMode.append,
    );
  } catch (e) {
    print(amarelo('Não foi possível salvar o resultado no ranking.'));
  }
}

/// Mostra os 5 melhores resultados.
void mostrarRanking(List<Resultado> ranking) {
  ordenarRanking(ranking);
  print(negrito('\n*** RANKING DOS ASTRONAUTAS (Top 5) ***'));
  int limite = ranking.length < 5 ? ranking.length : 5;
  for (int i = 0; i < limite; i++) {
    Resultado r = ranking[i];
    print('  ${i + 1}º ${r.nome} - ${r.acertos} de ${r.total} '
        '(${r.porcentagem.toStringAsFixed(0)}%) - nível ${r.nivel}');
  }
}
