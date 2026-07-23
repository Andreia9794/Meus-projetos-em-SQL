CREATE TABLE Consultores (
    id_consultor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    meta_mensal DECIMAL(10,2) NOT NULL
);

CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    empresa VARCHAR(100) NOT NULL,
    ramo VARCHAR(50)
);

CREATE TABLE Vendas (
    id_venda INT PRIMARY KEY AUTO_INCREMENT,
    id_consultor INT,
    id_cliente INT,
    valor_contrato DECIMAL(10,2),
    data_fechamento DATE
);