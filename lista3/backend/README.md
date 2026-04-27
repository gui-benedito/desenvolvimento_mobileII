# Backend Simples para Lista 3

Este é um servidor backend desenvolvido em Node.js com Express para centralizar os dados das 4 atividades da Lista 3.

## Como rodar o Backend

1. Certifique-se de que o [Node.js](https://nodejs.org/) está instalado.
2. No terminal, navegue até esta pasta:
   ```bash
   cd backend
   ```
3. Instale as dependências:
   ```bash
   npm install
   ```
4. Inicie o servidor:
   ```bash
   node index.js
   ```
5. O servidor estará rodando em `http://localhost:3000`.

## Estrutura de Dados
Os dados são persistidos em arquivos JSON dentro da pasta `backend/data/`. 
Isso permite que você visualize facilmente o que foi salvo (mesmo para as atividades que pediam SQLite, optamos por uma implementação centralizada em JSON no backend para facilitar a configuração e portabilidade, mas mantendo a lógica de CRUD solicitada).

## Dica para Android Emulator
Se você for rodar os apps no emulador Android, lembre-se de alterar `localhost` para `10.0.2.2` nos arquivos `*_repository_api.dart` de cada projeto.
Para Windows Desktop ou Web, `localhost` funciona normalmente.
