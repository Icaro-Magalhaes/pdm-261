# Avaliação 09 – Pokédex: Consumo de API REST e ListView Dinâmica

## 1. Identificação

- Disciplina: Programação de Dispositivos Móveis
- Professor: Ricardo Duarte Taveira
- Aluno: Ícaro Magalhães
- Avaliação: 09
- IA Generativa utilizada: Google Gemini

## 2. Objetivo

Desenvolver uma aplicação móvel em Dart e Flutter que consome uma API REST externa e apresenta os dados dinamicamente por meio de um ListView.

A aplicação desenvolvida consiste em uma Pokédex que consulta informações de Pokémon utilizando a API pública PokéAPI.

## 3. Tecnologias utilizadas

- Dart
- Flutter
- Visual Studio Code
- Pacote HTTP
- API REST
- JSON
- ListView.builder
- Gerenciamento de estado com setState
- Google Gemini
- Android

## 4. Tutorial de desenvolvimento

### 4.1. Criação do projeto

No terminal, executar:

```bash
flutter create --platforms=android avaliacao_09
cd avaliacao_09
flutter pub add http
```

### 4.2. Estrutura do projeto

```text
lib/
├── models/
│   └── pokemon.dart
├── services/
│   └── pokemon_service.dart
├── screens/
│   └── pokedex_screen.dart
└── main.dart
```

### 4.3. Modelo de dados

O arquivo pokemon.dart representa os objetos Pokémon utilizados pela aplicação a partir dos dados recebidos da API.

### 4.4. Consumo da API REST

O arquivo pokemon_service.dart é responsável pelas requisições HTTP GET à API pública:

https://pokeapi.co/api/v2/pokemon

Os dados recebidos em formato JSON são convertidos em objetos utilizados pela aplicação.

### 4.5. Interface e gerenciamento de estado

O arquivo pokedex_screen.dart é responsável pela interface da aplicação, utilizando ListView.builder para apresentar dinamicamente os Pokémon.

O gerenciamento de estado com setState permite atualizar a interface conforme os dados são recebidos.

### 4.6. Configuração da internet no Android

No arquivo android/app/src/main/AndroidManifest.xml, adicionar a permissão:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### 4.7. Execução da aplicação

Conectar um dispositivo Android ao computador e executar:

```bash
flutter pub get
flutter devices
flutter run
```

## 5. Funcionalidades verificadas

- Consumo de API REST externa.
- Exibição de nomes, imagens e números dos Pokémon.
- Listagem dinâmica de Pokémon.
- Carregamento de novos registros durante a rolagem.
- Atualização da lista pelo botão de recarregamento.
- Tratamento de falhas de conexão.
- Mensagem amigável em caso de ausência de internet.
- Execução em dispositivo móvel físico.

## 6. Evidências da execução

Aplicação executada em um Motorola Moto G200 5G.

### Tela inicial da Pokédex

<img src="print-pokedex.jpeg" width="300">

### Carregamento dinâmico da lista

<img src="print-lista-dinamica.jpeg" width="300">

### Tratamento de falha de conexão

<img src="print-sem-internet.jpeg" width="300">

## 7. Conclusão

O desenvolvimento desta aplicação possibilitou compreender a integração entre Flutter e APIs REST, utilizando requisições HTTP, conversão de dados JSON, gerenciamento de estado e construção de listas dinâmicas.

A aplicação foi executada com sucesso em um dispositivo móvel físico, demonstrando o carregamento dos dados, a atualização da interface e o tratamento de falhas de conexão.