const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = 3000;

app.use(cors());
app.use(bodyParser.json());

const DATA_DIR = path.join(__dirname, 'data');
if (!fs.existsSync(DATA_DIR)) {
  fs.mkdirSync(DATA_DIR);
}

const getFilePath = (name) => path.join(DATA_DIR, `${name}.json`);

const readData = (name, defaultVal = []) => {
  const filePath = getFilePath(name);
  if (!fs.existsSync(filePath)) return defaultVal;
  try {
    return JSON.parse(fs.readFileSync(filePath, 'utf8'));
  } catch (e) {
    return defaultVal;
  }
};

const writeData = (name, data) => {
  fs.writeFileSync(getFilePath(name), JSON.stringify(data, null, 2));
};

// 1. Perfil de Usuário
app.get('/profile', (req, res) => {
  res.json(readData('profile', { name: '', email: '' }));
});

app.post('/profile', (req, res) => {
  const { name, email } = req.body;
  writeData('profile', { name, email });
  res.json({ message: 'Perfil salvo com sucesso!' });
});

// 2. Gerenciador de Despesas
app.get('/expenses', (req, res) => {
  res.json(readData('expenses', []));
});

app.post('/expenses', (req, res) => {
  writeData('expenses', req.body);
  res.json({ message: 'Despesas salvas!' });
});

// 3. Registro de Frequência (Lista de Presença)
app.get('/frequency', (req, res) => {
  res.json(readData('frequency', []));
});

app.post('/frequency', (req, res) => {
  writeData('frequency', req.body);
  res.json({ message: 'Frequência salva!' });
});

// 4. Controle de Estoque
app.get('/inventory', (req, res) => {
  res.json(readData('inventory', []));
});

app.post('/inventory', (req, res) => {
  writeData('inventory', req.body);
  res.json({ message: 'Estoque salvo!' });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
