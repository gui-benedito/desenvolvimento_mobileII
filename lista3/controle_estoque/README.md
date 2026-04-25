# Controle de Estoque - Flutter + SQLite

Este projeto é um aplicativo de Controle de Estoque desenvolvido em Flutter. Ele permite cadastrar mercadorias (nome e quantidade) e gerenciar o inventário através de uma listagem persistente utilizando SQLite.

## Funcionalidades

- **Cadastro de Mercadorias**: Registro de nome e quantidade do produto.
- **Listagem de Estoque**: Visualização clara de todos os itens cadastrados.
- **Persistência SQLite**: Dados salvos localmente no dispositivo.
- **Exclusão de Itens**: Opção para remover produtos do estoque.
- **Arquitetura Multiplataforma**: Suporta Windows, Android, iOS e Web.

## Como Executar

### Desktop (Windows)
```powershell
flutter run -d windows
```

### Mobile (Android/iOS)
Certifique-se de ter um emulador ou dispositivo conectado e execute:
```powershell
flutter run
```

### Web
Para rodar na Web, lembre-se que o SQLite exige os arquivos binários (`sqlite3.wasm` e `sqflite_sw.js`) na pasta `web/`. Você pode tentar gerá-los com:
```powershell
flutter pub run sqflite_common_ffi_web:setup --force
```

## Estrutura de Pastas

- `lib/main.dart`: UI principal e lógica da página de estoque.
- `lib/src/product.dart`: Modelo da entidade Produto.
- `lib/src/inventory_repository.dart`: Repositório para operações de banco de dados.
- `lib/src/database/`: Provedores de fábrica de banco de dados (abstração multiplataforma).
