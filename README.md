# Desafio Técnico: API de Posts (Dreamlabs)

## Contexto

Este é um aplicativo de desafio técnico desenvolvido em Flutter para a Dreamlabs. O objetivo é consumir a API pública `jsonplaceholder` para buscar e exibir uma lista de todos os posts do endpoint `/posts` em uma interface limpa.

O foco é demonstrar a habilidade de consumir uma API RESTful, gerenciar o estado da aplicação (loading, success, error) e apresentar os dados em uma lista performática, seguindo os princípios da Arquitetura Limpa.

## 🚀 Requisitos Funcionais

1.  **Busca Automática:** Ao iniciar o app, ele deve buscar automaticamente a lista de posts.
2.  **Exibição em Lista:** Exibir todos os posts (`title` e `body`) em uma `ListView`.
3.  **Gerenciamento de Estado:** O app deve mostrar um indicador de `loading` (carregamento) enquanto busca os dados.
4.  **Tratamento de Erro:** Se a chamada de API falhar, deve ser exibida uma mensagem de erro clara.

## 🛠️ Tecnologias Utilizadas

* **Flutter (SDK)**: Framework principal para a UI.
* **Dart**: Linguagem de programação.
* **http**: Pacote para realizar as chamadas de API (HTTP).
* **Provider**: Para gerenciamento de estado reativo.

## 🎯 Objetivos de Aprendizado (Clean Architecture & SOLID)

* **Re-aplicação da Arquitetura Limpa:** Consolidar a separação das camadas `Domain`, `Data` e `Presentation` em um novo contexto.
* **Princípio da Responsabilidade Única (SRP):** Manter o `Provider` (ViewModel) responsável pelo estado, o `Repository` pelos dados e os `Widgets` apenas pela exibição.
* **Consumo de API (Async):** Lidar com o ciclo de vida de uma requisição assíncrona (`loading`, `success`, `error`).
* **Flutter Widgets:** Uso do `Consumer` (Provider) para reatividade e `ListView.builder` para performance.

## Endpoint da API (JSONPlaceholder)

| Método | URI | Descrição |
| :--- | :--- | :--- |
| `GET` | `https://jsonplaceholder.typicode.com/posts` | Lista todos os posts. |
