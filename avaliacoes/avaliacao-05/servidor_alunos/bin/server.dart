import 'dart:convert';
import 'dart:io';

import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';

class Aluno {
  final int id;
  final String nome;
  final String disciplina;
  final double media;
  final int faltas;

  const Aluno({
    required this.id,
    required this.nome,
    required this.disciplina,
    required this.media,
    required this.faltas,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'disciplina': disciplina,
      'media': media,
      'faltas': faltas,
    };
  }
}

final List<Aluno> alunos = [
  const Aluno(
    id: 1,
    nome: 'Ana Souza',
    disciplina: 'Programacao Mobile',
    media: 8.5,
    faltas: 5,
  ),
  const Aluno(
    id: 2,
    nome: 'Bruno Lima',
    disciplina: 'Programacao Mobile',
    media: 5.0,
    faltas: 10,
  ),
  const Aluno(
    id: 3,
    nome: 'Carla Mendes',
    disciplina: 'Programacao Mobile',
    media: 9.0,
    faltas: 25,
  ),
  const Aluno(
    id: 4,
    nome: 'Diego Oliveira',
    disciplina: 'Programacao Mobile',
    media: 6.0,
    faltas: 20,
  ),
  const Aluno(
    id: 5,
    nome: 'Maria Santos',
    disciplina: 'Programacao Mobile',
    media: 4.5,
    faltas: 23,
  ),
];

Response respostaJson(
  Object dados, {
  int status = 200,
}) {
  return Response(
    status,
    body: jsonEncode(dados),
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
    },
  );
}

Future<void> main() async {
  final router = Router();

  router.get('/', (Request request) {
    return Response.ok('Servidor de alunos - Avaliacao 05');
  });

  router.get('/alunos', (Request request) {
    return respostaJson({
      'total': alunos.length,
      'alunos': alunos.map((aluno) => aluno.toJson()).toList(),
    });
  });

  router.get('/alunos/<id>', (Request request, String id) {
    final numeroId = int.tryParse(id);

    for (final aluno in alunos) {
      if (aluno.id == numeroId) {
        return respostaJson(aluno.toJson());
      }
    }

    return respostaJson(
      {'erro': 'Aluno nao encontrado'},
      status: 404,
    );
  });

  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);

  final server = await shelf_io.serve(
    handler,
    InternetAddress.loopbackIPv4,
    8080,
  );

  print('Servidor iniciado na porta ${server.port}');
  print('Acesse http://localhost:8080/alunos');
}