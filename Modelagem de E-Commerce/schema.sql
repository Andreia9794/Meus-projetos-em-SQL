-- 1. Criação das Tabelas
CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_produto INT,
    data_pedido DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto)
);

-- 2. Inserção de Dados de Teste
INSERT INTO Clientes (nome, email) VALUES 
('Ana Silva', 'ana@email.com'),
('Carlos Souza', 'carlos@email.com');

INSERT INTO Produtos (nome_produto, preco) VALUES 
('Notebook', 3500.00),
('Mouse Sem Fio', 80.00);

INSERT INTO Pedidos (id_cliente, id_produto, data_pedido) VALUES 
(1, 1, '2026-07-20'),
(2, 2, '2026-07-21');

-- 3. Consulta Avançada (INNER JOIN)
SELECT 
    c.nome AS Cliente, 
    p.nome_produto AS Produto, 
    p.preco AS Valor, 
    ped.data_pedido AS Data
FROM Pedidos ped
INNER JOIN Clientes c ON ped.id_cliente = c.id_cliente
INNER JOIN Produtos p ON ped.id_produto = p.id_produto;