# 🏦 Conciliação de Transações Bancárias (Ledger/Extrato)

> Sistema para batimento automático e conciliação financeira entre o livro razão (*Ledger/Contabilidade*) e os extratos bancários fornecidos pelas instituições financeiras.

---

## 🎯 Sobre o Projeto

O **Conciliador de Transações Bancárias** simula a operação do setor financeiro/contábil de uma empresa. O sistema cruza os lançamentos internos (*Ledger*) com a movimentação real capturada no extrato do banco, identificando automaticamente divergências de valores, datas fora da janela de tolerância, transações não registradas ou pendências de compensação.

> **Objetivo:** Resolver o problema clássico de batimento contábil de forma automatizada, aplicando algoritmos de busca e cruzamento de dados de alta precisão.

---

## 🛠️ Funcionalidades

- **📋 Leitura e Processamento:** Leitura de lançamentos do Ledger interno e de extratos bancários externos.
- **🔄 Algoritmo de Batimento Automático:** Cruzamento por identificador único, valor exato ou combinação de valor e janela de datas.
- **🚨 Detecção de Divergências:**
  - Lançamentos presentes no *Ledger*, mas ausentes no extrato (pendência bancária).
  - Lançamentos no extrato, mas não contabilizados (tarifas, taxas ou depósitos não identificados).
  - Diferenças de valores entre a contabilidade e o banco (*discrepância de saldo*).
- **📊 Relatório de Conciliação:** Emissão de resumo consolidado com status da conciliação (`CONCILIADO`, `DIVERGENTE`, `PENDENTE_BANCO`, `PENDENTE_LEDGER`).

---

## 💻 Tecnologias e Conceitos Aplicados

- **Linguagem:** Java (JDK 11+) / Python (ou a linguagem do seu projeto)
- **Conceitos de Software:**
  - **Estruturas de Dados:** Uso de `Maps`/`Hashes` e `Lists` para otimizar a busca e reduzir a complexidade de tempo no cruzamento.
  - **Manipulação de Moeda:** Uso de tipos decimais de alta precisão (`BigDecimal` ou `Decimal`) para evitar erros de ponto flutuante em centavos.
  - **Manipulação de Tempo (`java.time` / `datetime`):** Comparação flexível considerando margens de compensação bancária (ex: D+1 ou D+2).
  - **Enumerações e Tipagem Forte:** Padronização dos tipos de lançamentos (`DEBITO`, `CREDITO`) e dos resultados do batimento.

---

## 📁 Estrutura do Projeto

```text
Conciliacao Bancaria/
├── src/
│   ├── model/           # Entidades (TransacaoLedger, TransacaoExtrato, ResultadoConciliacao)
│   ├── service/         # Algoritmo e regras de conciliação (ConciliadorService)
│   ├── enums/           # Status de conciliação e tipos de transação
│   └── Main.java        # Execução de cenários com massa de dados de teste
└── README.md            # Documentação do projeto