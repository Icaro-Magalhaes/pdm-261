# Avaliação 04 - Servidor de Alunos em Dart

## Descrição da atividade

Desenvolvimento de uma aplicação Dart que funciona como servidor HTTP, utilizando os pacotes Shelf e Shelf Router para disponibilizar informações de alunos no formato JSON.

## Funcionalidades testadas

- Listagem de todos os alunos cadastrados.
- Consulta individual de aluno pelo ID.
- Retorno dos dados no formato JSON.

## Tecnologias utilizadas

- Dart
- Shelf
- Shelf Router
- Visual Studio Code

## Como executar

Na pasta servidor_alunos, execute:

    dart pub get
    dart run bin/server.dart

## Endereços testados

- http://localhost:8080/alunos
- http://localhost:8080/alunos/2

## Evidências de execução

### Listagem de alunos

![Lista de alunos](print-lista-alunos.png)

### Consulta individual de aluno

![Consulta de aluno](print-consulta-aluno.png)
