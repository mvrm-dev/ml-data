-- ===========================================
-- Script - SQL Server
-- Criação de tabelas, inserção e consulta
-- ===========================================

-- Usar o banco criado
USE datalake_local;
GO

-- Criar tabelas
CREATE TABLE Clientes (
    IdCliente INT PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100),
    Cidade NVARCHAR(50)
);

CREATE TABLE Produtos (
    IdProduto INT PRIMARY KEY IDENTITY(1,1),
    NomeProduto NVARCHAR(100),
    Preco DECIMAL(10,2)
);

CREATE TABLE Pedidos (
    IdPedido INT PRIMARY KEY IDENTITY(1,1),
    IdCliente INT,
    IdProduto INT,
    Quantidade INT,
    DataPedido DATE,
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),
    FOREIGN KEY (IdProduto) REFERENCES Produtos(IdProduto)
);

-- Inserir dados
INSERT INTO Clientes (Nome, Cidade)
VALUES 
('Ana Souza', 'São Paulo'),
('Bruno Lima', 'Campinas'),
('Carla Mendes', 'Rio de Janeiro');

INSERT INTO Produtos (NomeProduto, Preco)
VALUES
('Café Orgânico', 25.90),
('Mel Artesanal', 18.50),
('Queijo Minas', 35.00);

INSERT INTO Pedidos (IdCliente, IdProduto, Quantidade, DataPedido)
VALUES
(1, 1, 2, '2025-10-15'),
(2, 3, 1, '2025-10-16'),
(3, 2, 3, '2025-10-17');

-- Consulta -- Mostra quem fez pedidos, nome do produto, a quantidade comprada, valor total e a data do pedido
SELECT 
    c.Nome AS Cliente,
    p.NomeProduto AS Produto,
    ped.Quantidade,
    (p.Preco * ped.Quantidade) AS Total,
    ped.DataPedido
FROM Pedidos ped
INNER JOIN Clientes c ON ped.IdCliente = c.IdCliente
INNER JOIN Produtos p ON ped.IdProduto = p.IdProduto
ORDER BY ped.DataPedido;