# 🛒 Modelagem de E-Commerce (SQL)

> Modelagem e implementação de banco de dados relacional para controle de clientes, produtos e pedidos de vendas, com foco em integridade referencial e consultas relacionais (`INNER JOIN`).

---

## 🎯 Sobre o Projeto

Este projeto consiste na criação da estrutura de um banco de dados relacional simples para gerenciar o fluxo essencial de um e-commerce ou sistema de vendas. A solução contempla desde o schema DDL (DDL/DML) até a realização de consultas analíticas para relacionar os dados das compras efetuadas.

> **Objetivo:** Demonstrar o uso prático de chave primária, chave estrangeira, restrições de integridade (`UNIQUE`, `NOT NULL`) e cruzamento de tabelas através do `INNER JOIN`.

---

## 🛠️ Estrutura do Banco de Dados

O modelo é composto por três tabelas conectadas por relacionamentos de **1 para N (1:N)**:

- **`Clientes`**: Armazena as informações dos compradores com garantia de unicidade de e-mail.
- **`Produtos`**: Cadastro de itens disponíveis com seus respectivos preços unitários.
- **`Pedidos`**: Tabela associativa que relaciona o cliente ao produto comprado e a data da transação.

---

## 💻 Conceitos e Comandos SQL Aplicados

- **DDL (Data Definition Language):**
  - Chaves Primárias Autoincrementáveis (`PRIMARY KEY AUTO_INCREMENT`).
  - Restrições de Integridade (`NOT NULL`, `UNIQUE`).
  - Chaves Estrangeiras (`FOREIGN KEY`) para garantir integridade referencial entre pedidos, clientes e produtos.
- **DML (Data Manipulation Language):**
  - Inserção de dados de teste (`INSERT INTO`).
- **DQL (Data Query Language):**
  - Consultas avançadas relacionando tabelas via `INNER JOIN` com uso de aliases (`AS`).

---

## 📁 Estrutura dos Arquivos

```text
Gestao de Pedidos/
├── script.sql       # Script contendo a DDL, DML e as consultas
└── README.md        # Documentação do projeto