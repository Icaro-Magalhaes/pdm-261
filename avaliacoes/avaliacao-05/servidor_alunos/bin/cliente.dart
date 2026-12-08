import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> main() async {
  final url = Uri.parse('http://127.0.0.1:8080/alunos');

  try {
    final resposta = await http.get(url);

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(
        utf8.decode(resposta.bodyBytes),
      );

      final alunos = dados['alunos'] as List;

      print('RELATORIO DE SITUACAO DOS ALUNOS');
      print('=' * 90);

      print(
        'ID'.padRight(5) +
        'NOME'.padRight(20) +
        'DISCIPLINA'.padRight(23) +
        'MEDIA'.padRight(8) +
        'FALTAS'.padRight(9) +
        'MENSAGEM',
      );

      print('-' * 90);

      for (final aluno in alunos) {
        final int id = aluno['id'];
        final String nome = aluno['nome'];
        final String disciplina = aluno['disciplina'];
        final double media = (aluno['media'] as num).toDouble();
        final int faltas = aluno['faltas'];

        String mensagem;

        if (faltas > 20) {
          mensagem = 'Reprovado por Faltas';
        } else if (media < 6.0) {
          mensagem = 'Reprovado';
        } else {
          mensagem = 'Aprovado';
        }

        print(
          id.toString().padRight(5) +
          nome.padRight(20) +
          disciplina.padRight(23) +
          media.toStringAsFixed(1).padRight(8) +
          faltas.toString().padRight(9) +
          mensagem,
        );
      }

      print('=' * 90);
      print('Total de alunos: ${alunos.length}');
    } else {
      print('Erro HTTP: ${resposta.statusCode}');
    }
  } catch (erro) {
    print('Erro ao acessar o servidor: $erro');
  }
}