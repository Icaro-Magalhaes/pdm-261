# Avaliação 08 – Carrinho de Compras com Flutter e Provider

## Identificação

- Disciplina: Programação de Dispositivos Móveis
- Professor: Ricardo Duarte Taveira
- Aluno: Ícaro Magalhães
- Avaliação: 08

## 1. Objetivo

Desenvolver uma aplicação móvel utilizando Dart e Flutter que implemente um carrinho de compras com gerenciamento de estado por meio do pacote Provider.

## 2. Tecnologias utilizadas

- Dart
- Flutter
- Provider
- Material Design
- Visual Studio Code
- Android
- GitHub

## 3. Funcionalidades

- Exibição de um catálogo de produtos.
- Adição de produtos ao carrinho.
- Alteração da quantidade dos produtos.
- Remoção de produtos.
- Atualização dinâmica do valor total.
- Indicador de quantidade de itens no carrinho.
- Finalização da compra.
- Exibição do carrinho vazio.

## 4. Tutorial de desenvolvimento

### 4.1. Criação do projeto

No terminal, execute:

```bash
flutter create --platforms=android avaliacao_08
cd avaliacao_08
```

### 4.2. Instalação do Provider

Execute o comando:

```bash
flutter pub add provider
```

O Provider permite compartilhar e atualizar o estado da aplicação, fazendo com que a interface reaja às alterações realizadas no carrinho.

### 4.3. Organização dos arquivos

O projeto foi organizado da seguinte forma:

```text
lib/
├── models/
│   ├── product.dart
│   └── cart_item.dart
├── providers/
│   └── cart_provider.dart
├── screens/
│   ├── catalog_screen.dart
│   └── cart_screen.dart
└── main.dart
```

### 4.4. Criação dos modelos

O arquivo `product.dart` representa os produtos disponíveis no catálogo.

O arquivo `cart_item.dart` representa os produtos adicionados ao carrinho e suas respectivas quantidades.

### 4.5. Gerenciamento de estado

O arquivo `cart_provider.dart` concentra a lógica de gerenciamento do carrinho de compras.

O gerenciamento de estado permite adicionar e remover produtos, alterar quantidades e atualizar automaticamente o valor total da compra.

### 4.6. Criação das telas

O arquivo `catalog_screen.dart` apresenta o catálogo de produtos e permite adicioná-los ao carrinho.

O arquivo `cart_screen.dart` apresenta os produtos selecionados, suas quantidades, valores e opções de gerenciamento da compra.

### 4.7. Configuração da aplicação

O arquivo `main.dart` é responsável pela inicialização da aplicação e pela disponibilização do Provider para as telas.

### 4.8. Execução do aplicativo

Para instalar as dependências:

```bash
flutter pub get
```

Para identificar os dispositivos disponíveis:

```bash
flutter devices
```

Para executar a aplicação:

```bash
flutter run
```

## 5. Testes realizados

A aplicação foi instalada e executada em um dispositivo físico Motorola Moto G200 5G, com Android 12.

Foram verificados:

- Carregamento do catálogo de produtos.
- Adição de produtos ao carrinho.
- Aumento da quantidade dos produtos.
- Remoção de produtos.
- Atualização automática do valor total.
- Finalização da compra.
- Exibição do carrinho vazio.
- Execução independente da conexão com o computador.

## 6. Evidências da execução

### Catálogo de produtos

<img src="print-catalogo.jpeg" width="300">

### Carrinho de compras

<img src="print-carrinho.jpeg" width="300">

### Carrinho após a finalização da compra

<img src="print-carrinho-vazio.jpeg" width="300">

## 7. Conclusão

## 8. Utilização de Inteligência Artificial Generativa

Conforme orientação do professor, foi utilizado o Google Gemini para a elaboração do tutorial inicial de desenvolvimento da aplicação.

### Prompt utilizado

> Crie um tutorial completo e passo a passo para desenvolver uma aplicação em Dart e Flutter que implemente um carrinho de compras utilizando gerenciamento de estado com Provider.

O tutorial gerado serviu como base para a implementação do aplicativo, com apoio complementar do ChatGPT durante a configuração, execução, testes e documentação do projeto.


O desenvolvimento desta aplicação possibilitou compreender a utilização do Provider para o gerenciamento de estado em Flutter, demonstrando como diferentes telas podem compartilhar informações e atualizar dinamicamente seus componentes.

A aplicação foi executada com sucesso em um dispositivo móvel físico, demonstrando na prática as principais funcionalidades propostas para a avaliação.
