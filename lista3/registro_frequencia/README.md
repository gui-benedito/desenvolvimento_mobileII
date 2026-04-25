# Registro de Frequência - Flutter + SQLite

Este projeto é um aplicativo de Registro de Frequência (Lista de Presença) desenvolvido em Flutter como parte de um exercício acadêmico. O aplicativo permite a inserção de nomes e a visualização de uma lista persistente, utilizando um banco de dados SQLite para armazenamento.

## Funcionalidades

- **Registro de Presença**: Campo para inserção de nomes.
- **Listagem em Tempo Real**: Visualização imediata dos nomes registrados.
- **Persistência de Dados**: Armazenamento seguro utilizando SQLite.
- **Exclusão**: Funcionalidade para remover registros da lista e do banco de dados.
- **Multiplataforma**: Suporte para Windows e Web.

## Requisitos de Execução

### 1. Windows (Recomendado)
Para rodar a versão Desktop no Windows, basta executar:
```powershell
flutter run -d windows
```
Nesta plataforma, o SQLite funciona nativamente sem configurações adicionais.

## Estrutura do Projeto

- `lib/main.dart`: Interface do usuário e lógica da página principal.
- `lib/src/attendance_record.dart`: Modelo de dados.
- `lib/src/attendance_repository.dart`: Abstração do banco de dados e implementação SQLite.
- `lib/src/database/`: Provedores de fábrica do banco de dados específicos para cada plataforma.
