-- 1. Criação do Livro Razão (Ledger de Transações)
CREATE TABLE Transacoes (
    id_transacao INT PRIMARY KEY AUTO_INCREMENT,
    id_conta INT NOT NULL,
    tipo VARCHAR(10) NOT NULL, -- 'CREDITO' ou 'DEBITO'
    valor DECIMAL(12, 2) NOT NULL,
    data_transacao DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. Inserção de Histórico
INSERT INTO Transacoes (id_conta, tipo, valor) VALUES 
(1001, 'CREDITO', 5000.00), -- Depósito Inicial
(1001, 'DEBITO', 150.00),   -- Compra no Cartão
(1001, 'DEBITO', 2000.00),  -- Pagamento de Aluguel
(1002, 'CREDITO', 1200.00);

-- 3. Query de Extrato com Cálculo do Saldo Atual por Conta
SELECT 
    id_conta,
    SUM(CASE WHEN tipo = 'CREDITO' THEN valor ELSE 0 END) AS total_entradas,
    SUM(CASE WHEN tipo = 'DEBITO' THEN valor ELSE 0 END) AS total_saidas,
    SUM(CASE WHEN tipo = 'CREDITO' THEN valor ELSE -valor END) AS saldo_final
FROM Transacoes
GROUP BY id_conta;