# 🏢 Banco de Dados de Consultoria de Vendas B2B

> Estrutura de banco de dados relacional projetada para mapear, gerenciar e analisar o pipeline de vendas complexas em consultorias corporativas Business-to-Business (B2B).

---

## 🎯 Sobre o Projeto

Vendas no mercado B2B envolvem ciclos longos de negociação, múltiplos tomadores de decisão, propostas personalizadas e métricas específicas de conversão. Este projeto fornece a modelagem completa de um banco de dados relacional capaz de centralizar desde a prospecção inicial (*leads*) até o fechamento de contratos de consultoria, além de permitir consultas analíticas para apoio à tomada de decisão estratégica.

> **Objetivo:** Aplicar conceitos avançados de modelagem relacional (DDL/DML), integridade referencial, normalização e consultas SQL analíticas voltadas ao contexto do mercado corporativo.

---

## 🛠️ Funcionalidades e Escopo do Modelo

- **👔 Gestão de Clientes Corporativos:** Registro de empresas clientes, porte, segmento de mercado, faturamento estimado e contatos de tomada de decisão (*Stakeholders*).
- **💼 Funil de Vendas (Pipeline):** Acompanhamento das etapas do ciclo de negociação (*Prospecção*, *Qualificação*, *Apresentação de Proposta*, *Negociação*, *Fechado/Ganho*, *Perdido*).
- **📜 Gestão de Propostas e Contratos:** Registro do valor total dos projetos, cronograma de execução, entregáveis e termos de pagamento.
- **🧑‍💼 Performance da Equipe de Consultores:** Mapeamento de responsáveis por conta (*Account Executives* / *Consultores*), comissões e histórico de interações.
- **📊 Indicadores de Vendas (KPIs):** Estrutura otimizada para cálculo de métricas como *Ticket Médio*, *Taxa de Conversão*, *Ciclo Médio de Venda* e *Valor do Pipeline (ARR/MRR)*.

---

## 💻 Tecnologias e Conceitos Aplicados

- **Linguagem / SGBD:** SQL (Compatível com PostgreSQL, MySQL ou SQL Server)
- **Conceitos de Banco de Dados:**
  - **Modelagem Relacional:** Diagrama Entidade-Relacionamento (DER) e Normalização (1FN, 2FN e 3FN).
  - **Integridade de Dados:** Chaves Primárias (`PRIMARY KEY`), Chaves Estrangeiras (`FOREIGN KEY`), restrições (`NOT NULL`, `CHECK`, `UNIQUE`).
  - **DML Avançado:** Consultas com `JOIN`s múltiplos, subconsultas, funções de agregação (`SUM`, `AVG`, `COUNT`) e agrupamento (`GROUP BY`, `HAVING`).
  - **Visões e Rotinas:** Criação de `VIEWS` para relatórios gerenciais e `INDEXES` para otimização de performance em buscas frequentes.

---

## 📁 Estrutura do Projeto

```text
Banco de Dados Consultoria B2B/
├── scripts/
│   ├── 01_schema.sql         # Criação das tabelas e relacionamentos (DDL)
│   ├── 02_inserts.sql        # Povoamento de dados de teste (DML)
│   └── 03_queries_kpi.sql    # Consultas SQL para relatórios e indicadores
├── docs/
│   └── der_diagrama.png      # Diagrama Entidade-Relacionamento (DER)
└── README.md                 # Documentação do projeto