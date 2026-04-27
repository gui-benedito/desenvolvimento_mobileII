# Lista 3 - Programação para Dispositivos Móveis II

Este repositório contém as quatro atividades da Lista 3, integradas a um backend centralizado para persistência de dados.

## 📂 Estrutura do Projeto

- **backend/**: Servidor Node.js/Express que gerencia os dados via API REST.
- **perfil_usuario/**: Atividade 1 - Gerenciamento de Perfil com persistência em JSON (via API).
- **gerenciador_despeses/**: Atividade 2 - Controle de Despesas (via API).
- **registro_frequencia/**: Atividade 3 - Registro de Presença/Frequência (via API).
- **controle_estoque/**: Atividade 4 - Controle de Estoque com CRUD completo (via API).

---

## 🚀 Como Executar o Backend

O backend é essencial para que os aplicativos Flutter possam salvar e carregar os dados.

1.  **Pré-requisitos**: Tenha o [Node.js](https://nodejs.org/) instalado.
2.  **Navegue até a pasta**:
    ```bash
    cd lista3/backend
    ```
3.  **Instale as dependências**:
    ```bash
    npm install
    ```
4.  **Inicie o servidor**:
    ```bash
    node index.js
    ```
5.  O servidor estará disponível em `http://localhost:3000`.

---

## 📱 Como Executar as Listas (Apps Flutter)

Cada pasta dentro de `lista3` (exceto `backend`) é um projeto Flutter independente.

1.  **Pré-requisitos**: Tenha o [Flutter SDK](https://docs.flutter.dev/get-started/install) configurado.
2.  **Escolha uma atividade** (ex: `registro_frequencia`):
    ```bash
    cd lista3/registro_frequencia
    ```
3.  **Obtenha as dependências**:
    ```bash
    flutter pub get
    ```
4.  **Execute o aplicativo**:
    ```bash
    flutter run
    ```
    *Selecione o dispositivo desejado (Windows, Chrome ou Emulador).*

---

## ⚠️ Configuração Importante (IP do Servidor)

Por padrão, os aplicativos estão configurados para acessar o backend em `localhost`. 

- **Windows Desktop / Web**: Funciona sem alterações.
- **Emulador Android**: Você deve alterar a URL base nos repositórios (`*_repository_api.dart`) de `localhost` para `10.0.2.2`.
- **Dispositivo Físico**: Utilize o endereço IP da sua máquina na mesma rede Wi-Fi.

---

**Desenvolvido por:** Guilherme Benedito
**Disciplina:** Programação para Dispositivos Móveis II - FATEC
