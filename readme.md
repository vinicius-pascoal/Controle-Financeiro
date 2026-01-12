# 📱 Controle Financeiro Pessoal

App mobile desenvolvido em **Flutter + SQLite** para controle financeiro pessoal, permitindo registrar **entradas e saídas**, organizar por **categorias**, visualizar **gráficos financeiros** e **exportar dados em CSV**.

---

## 🎯 Objetivo do Projeto

Ajudar usuários a acompanhar sua vida financeira de forma simples, offline e visual, servindo também como um **projeto de portfólio profissional** demonstrando boas práticas de arquitetura e persistência local.

---

## 🧱 Stack Tecnológica

### Mobile
- **Flutter (Dart)**
- Material 3

### Gerenciamento de Estado
- **Riverpod** (recomendado)

### Banco de Dados Local
- **SQLite**
- `sqflite`
- `path_provider`

### Gráficos
- `fl_chart`

### Exportação de Dados
- `csv`
- `share_plus`

---

## 📂 Arquitetura do Projeto

O projeto segue **Clean Architecture**, separando responsabilidades em camadas bem definidas.

```
lib/
 ├── core/
 │    ├── database/
 │    │    └── database_helper.dart
 │    ├── theme/
 │    └── utils/
 │         └── csv_exporter.dart
 │
 ├── features/
 │    ├── transactions/
 │    │    ├── data/
 │    │    │    ├── models/
 │    │    │    │    └── transaction_model.dart
 │    │    │    ├── datasources/
 │    │    │    │    └── transaction_local_datasource.dart
 │    │    │    └── repositories/
 │    │    │         └── transaction_repository_impl.dart
 │    │    │
 │    │    ├── domain/
 │    │    │    ├── entities/
 │    │    │    │    └── transaction.dart
 │    │    │    ├── repositories/
 │    │    │    │    └── transaction_repository.dart
 │    │    │    └── usecases/
 │    │    │         ├── add_transaction.dart
 │    │    │         ├── get_transactions.dart
 │    │    │         └── delete_transaction.dart
 │    │    │
 │    │    └── presentation/
 │    │         ├── pages/
 │    │         │    ├── home_page.dart
 │    │         │    ├── add_transaction_page.dart
 │    │         │    └── stats_page.dart
 │    │         └── controllers/
 │    │              └── transaction_controller.dart
 │
 └── main.dart
```

---

## 🗄️ Banco de Dados (SQLite)

### Tabela: `transactions`

```sql
CREATE TABLE transactions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT,
  amount REAL,
  type TEXT, -- income | expense
  category TEXT,
  date TEXT
);
```

---

## 💰 Funcionalidades Principais

### ✔️ Transações
- Registrar **entradas** e **saídas**
- Definir categoria
- Selecionar data
- Editar e remover registros

### ✔️ Categorias
- Alimentação
- Aluguel
- Transporte
- Lazer
- Outros

*(Categorias podem ser facilmente extensíveis)*

---

## 📊 Gráficos Disponíveis

- 📈 Evolução do saldo ao longo do tempo
- 🥧 Gastos por categoria
- 📊 Comparativo de entradas vs saídas

Todos os gráficos são **dinâmicos e animados**.

---

## 📤 Exportação CSV

- Exportar todas as transações
- Arquivo `.csv` compatível com Excel e Google Sheets
- Compartilhamento via WhatsApp, Email ou Drive

### Campos do CSV
```
Título | Valor | Tipo | Categoria | Data
```

---

## 📱 Telas do App

- 🏠 **Home**
  - Saldo atual
  - Lista de transações
  - Filtro por mês

- ➕ **Nova Transação**
  - Valor
  - Tipo (Entrada / Saída)
  - Categoria
  - Data

- 📊 **Estatísticas**
  - Gráficos financeiros

- ⚙️ **Configurações**
  - Exportar CSV
  - Tema escuro
  - Resetar dados

---

## 🧠 Regras de Negócio

- Não permitir valores zerados
- Categoria obrigatória
- Data padrão é o dia atual
- Entrada e saída são diferenciadas por tipo

---

## 🌟 Diferenciais para Portfólio

- Offline-first
- SQLite
- Clean Architecture
- Código organizado e escalável
- Gráficos animados
- Exportação de dados

---

## 🚀 Possíveis Evoluções

- Login com Firebase
- Sincronização em nuvem
- Múltiplas carteiras
- Metas financeiras
- Backup automático

---

## ▶️ Como Executar

```bash
flutter pub get
flutter run
```

---

## 📄 Licença

Projeto para fins educacionais e portfólio.

