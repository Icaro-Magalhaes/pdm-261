# Avaliação 05 - Cliente HTTP em Dart

## Descrição da atividade

Desenvolvimento de uma aplicação cliente HTTP em Dart para acessar o servidor Web desenvolvido na Avaliação 04, com a estrutura de dados dos alunos modificada.

## Funcionalidades implementadas

- Comunicação entre cliente e servidor via HTTP.
- Consulta de todos os alunos cadastrados.
- Recebimento e tratamento dos dados no formato JSON.
- Verificação da situação acadêmica dos alunos.
- Exibição de relatório com ID, nome, disciplina, média, faltas e mensagem.

## Critérios de avaliação

- Faltas superiores a 20: Reprovado por Faltas.
- Média inferior a 6,0: Reprovado.
- Média igual ou superior a 6,0 e até 20 faltas: Aprovado.

## Tecnologias utilizadas

- Dart
- Shelf
- Shelf Router
- HTTP
- Visual Studio Code

## Como executar

Na pasta servidor_alunos, instale as dependências:

```bash
dart pub get
```

No primeiro terminal, execute o servidor:

```bash
dart run bin/server.dart
```

No segundo terminal, dentro da mesma pasta, execute o cliente:

```bash
dart run bin/cliente.dart
```

## Evidência da execução

![Resultado da execução do cliente HTTP](print-resultado-cliente.png)
