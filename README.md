# 🗄️ Repositório de Projetos em SQL & Soluções Financeiras

> Coleção de projetos focados em modelagem de dados relacional, lógica financeira, análise de vendas B2B e automação de conciliação bancária.

---

## 📌 Sobre o Repositório

Este repositório centraliza uma série de soluções práticas desenvolvidas para demonstrar domínio em **modelagem de banco de dados (DDL/DML/DQL)**, **regras de negócios financeiras**, **integridade de dados** e **consultas analíticas**. 

Os projetos variam desde schemas relacionais para e-commerce até algoritmos de batimento contábil e pipelines de vendas corporativas.

---

## 🚀 Projetos Incluídos

| Projeto | Descrição | Principais Tecnologias / Conceitos |
| :--- | :--- | :--- |
| **🏢 Consultoria de Vendas B2B** | Banco de dados para gestão de leads, funil de vendas, contratos e KPIs de consultoria corporativa. | SQL, Modelagem Relacional (1FN-3FN), Views, KPIs, JOINs complexos. |
| **🏦 Conciliação Bancária** | Sistema para batimento automático entre livro razão (*Ledger*) e extrato bancário externo. | Algoritmos de busca, Tipos Decimais de Alta Precisão, Manipulação de Datas. |
| **🛒 Modelagem de E-Commerce** | Schema essencial para gestão de clientes, catálogo de produtos e relacionamento de pedidos. | DDL, DML, DQL (`INNER JOIN`), Chaves Primárias/Estrangeiras. |

---

## 🛠️ Tecnologias e Conceitos Gerais

- **Linguagens & SGBDs:** SQL (PostgreSQL, MySQL, SQL Server) e suporte em Java/Python para motores de regras.
- **Modelagem e Estrutura:**
  - Normalização até 3ª Forma Normal (3FN).
  - Modelagem Entidade-Relacionamento (DER).
  - Mapeamento de relacionamentos 1:N e N:N.
- **Integridade & Segurança de Dados:**
  - Aplicação rigorosa de restrições (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`).
  - Precisão decimal para operações financeiras evitando erros de arredondamento.
- **Análise e Relatórios (DQL):**
  - Consultas com junções múltiplas (`JOIN`s), agregação (`GROUP BY`, `HAVING`) e subconsultas.
  - Criação de visões (`VIEWS`) para métricas de negócios (*ARR/MRR*, *Ticket Médio*, *Taxa de Conversão*).

---

## 📂 Estrutura do Repositório

```text
.
├── 01-Consultoria-Vendas-B2B/
│   ├── scripts/             # DDL, DML e Consultas KPI
│   ├── docs/                # Diagramas DER
│   └── README.md            # Documentação específica
│
├── 02-Conciliacao-Bancaria/
│   ├── src/                 # Lógica do algoritmo de batimento
│   └── README.md            # Documentação específica
│
├── 03-Modelagem-Ecommerce/
│   ├── script.sql           # Script SQL unificado
│   └── README.md            # Documentação específica
│
└── README.md                # Documentação principal (este arquivo)
