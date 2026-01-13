CREATE TABLE  Usuario (
    DataNasc DATE,
    Email VARCHAR(200),
    Nome VARCHAR(200),
    ID INTEGER PRIMARY KEY,
    Telefone VARCHAR(200),
    CPF VARCHAR(200)
);

CREATE TABLE  Produto (
    ID INTEGER PRIMARY KEY,
    Nome VARCHAR(200),
    Descricao VARCHAR(200),
    Preco FLOAT,
    Estoque INTEGER
);

CREATE TABLE Carrinho (
    ID INTEGER PRIMARY KEY,
    StatusEntrega VARCHAR(200),
    StatusPagamento VARCHAR(200),
    Endereco VARCHAR(200),
    FormaPagamento VARCHAR(200),
    Valor FLOAT,
    fk_Usuario_ID INTEGER
);

CREATE TABLE  itemCarrinho_Tem (
    ID INTEGER PRIMARY KEY,
    Quantidade VARCHAR(200),
    fk_Carrinho_ID INTEGER,
    fk_Produto_ID INTEGER
);

CREATE TABLE  Pecas (
    ID INTEGER PRIMARY KEY,
    Nome VARCHAR(200),
    Tipo VARCHAR(200),
    Marca VARCHAR(200),
    Preco FLOAT,
    Estoque INTEGER
);

CREATE TABLE composicaoProduto_tem (
    ID INTEGER PRIMARY KEY,
    Quantidade VARCHAR(200),
    fk_Produto_ID INTEGER,
    fk_Pecas_ID INTEGER
);
 
ALTER TABLE Carrinho ADD CONSTRAINT FK_Carrinho_2
    FOREIGN KEY (fk_Usuario_ID)
    REFERENCES  Usuario (ID)
    ON DELETE SET NULL;
 
ALTER TABLE  itemCarrinho_Tem ADD CONSTRAINT FK_itemCarrinho_Tem_2
    FOREIGN KEY (fk_Carrinho_ID)
    REFERENCES Carrinho (ID);
 
ALTER TABLE  itemCarrinho_Tem ADD CONSTRAINT FK_itemCarrinho_Tem_3
    FOREIGN KEY (fk_Produto_ID)
    REFERENCES  Produto (ID);
 
ALTER TABLE composicaoProduto_tem ADD CONSTRAINT FK_composicaoProduto_tem_2
    FOREIGN KEY (fk_Produto_ID)
    REFERENCES  Produto (ID);
 
ALTER TABLE composicaoProduto_tem ADD CONSTRAINT FK_composicaoProduto_tem_3
    FOREIGN KEY (fk_Pecas_ID)
    REFERENCES  Pecas (ID);

INSERT INTO Usuario (ID, Nome, CPF, Email, Telefone, DataNasc) VALUES
(1, 'Lucas Silva', '123.456.789-00', 'lucas@email.com', '11999999999', '2000-01-10'),
(2, 'Ana Lima', '234.567.890-11', 'ana@email.com', '11988888888', '1998-05-22'),
(3, 'Marcos Alves', '345.678.901-22', 'marcos@email.com', '11977777777', '2001-09-14'),
(4, 'Fernanda Costa', '456.789.012-33', 'fernanda@email.com', '11966666666', '1995-03-30'),
(5, 'Paulo Mendes', '567.890.123-44', 'paulo@email.com', '11955555555', '1990-07-01'),
(6, 'Juliana Rocha', '678.901.234-55', 'juliana@email.com', '11944444444', '2002-11-18'),
(7, 'Roberto Nunes', '789.012.345-66', 'roberto@email.com', '11933333333', '1987-04-12'),
(8, 'Camila Ribeiro', '890.123.456-77', 'camila@email.com', '11922222222', '1999-08-08'),
(9, 'Tiago Oliveira', '901.234.567-88', 'tiago@email.com', '11911111111', '1996-06-25'),
(10, 'Larissa Sousa', '012.345.678-99', 'larissa@email.com', '11900000000', '2003-12-05');

INSERT INTO Produto (ID, Nome, Descricao, Preco, Estoque) VALUES
(1, 'PC Gamer Titan', 'Ryzen 5 + RTX 3060 + 16GB RAM', 4999.90 5),
(2, 'PC Workstation Pro', 'Intel i7 + Quadro P1000 + 32GB RAM', 6999.90, 3),
(3, 'PC Gamer Storm', 'Ryzen 7 + RTX 4060 + 32GB RAM', 7599.00, 4),
(4, 'Mini PC Office', 'Intel i3 + 8GB + 256GB SSD', 1999.90, 8),
(5, 'PC Gamer Compact', 'Intel i5 + RTX 3050 + 16GB RAM', 5499.00, 6),
(6, 'PC Ultra Render', 'Ryzen 9 + RTX 4080 + 64GB RAM', 15499.00, 2),
(7, 'PC Design Pro', 'M1 Mac Mini + 16GB RAM', 9999.90, 1),
(8, 'PC Gamer Entry', 'Ryzen 3 + GTX 1650 + 8GB RAM', 3599.00, 7),
(9, 'PC Full Office', 'Intel i5 + 16GB + SSD 512GB', 3499.90, 9),
(10, 'PC Gamer Extreme', 'Intel i9 + RTX 4090 + 128GB RAM', 24999.00, 1);

INSERT INTO Pecas (ID, Nome, Tipo, Marca, Preco, Estoque) VALUES
(1, 'Ryzen 5 5600', 'Processador', 'AMD', 899.90, 10),
(2, 'Intel i7 12700K', 'Processador', 'Intel', 1799.90, 5),
(3, 'RTX 3060 12GB', 'Placa de Video', 'NVIDIA', 2399.90, 7),
(4, 'RTX 4060 8GB', 'Placa de Video', 'NVIDIA', 2699.00, 6),
(5, '16GB RAM DDR4', 'Memoria', 'Corsair', 349.90, 15),
(6, '32GB RAM DDR4', 'Memoria', 'Corsair', 599.90, 8),
(7, 'SSD NVMe 1TB', 'Armazenamento', 'Kingston', 399.00, 12),
(8, 'Fonte 650W', 'Fonte', 'Corsair', 499.00, 10),
(9, 'Placa-Mãe B550', 'Placa-Mae', 'ASUS', 699.00, 5),
(10, 'Gabinete Gamer RGB', 'Gabinete', 'Cooler Master', 599.90, 9);

INSERT INTO composicaoProduto_tem (ID, Quantidade, fk_Produto_ID, fk_Pecas_ID) VALUES
(1, '1', 1, 1),
(2, '1', 1, 3),
(3, '2', 1, 5),
(4, '1', 1, 7),
(5, '1', 1, 9),
(6, '1', 2, 2),
(7, '2', 2, 6),
(8, '1', 2, 7),
(9, '1', 2, 9),
(10, '1', 2, 10);

INSERT INTO Carrinho (ID, StatusEntrega, StatusPagamento, Endereco, FormaPagamento, Valor, fk_Usuario_ID) VALUES
(1, 'Enviado', 'Aprovado', 'Rua A, 100, SP', 'Cartão de Crédito', 4999.90, 1),
(2, 'Pendente', 'Aguardando', 'Rua B, 200, SP', 'Pix', 1999.90, 2),
(3, 'Saiu para entrega', 'Pago', 'Rua C, 300, SP', 'Boleto', 7599.00, 3),
(4, 'Entregue', 'Aprovado', 'Rua D, 400, SP', 'Cartão de Débito', 15499.00, 4),
(5, 'Enviado', 'Aprovado', 'Rua E, 500, SP', 'Pix', 5499.00, 5),
(6, 'Pendente', 'Aguardando', 'Rua F, 600, SP', 'Boleto', 6999.00, 6),
(7, 'Saiu para entrega', 'Pago', 'Rua G, 700, SP', 'Pix', 3599.00, 7),
(8, 'Entregue', 'Aprovado', 'Rua H, 800, SP', 'Cartão de Crédito', 24999.00, 8),
(9, 'Cancelado', 'Rejeitado', 'Rua I, 900, SP', 'Cartão de Crédito', 3499.00, 9),
(10, 'Entregue', 'Aprovado', 'Rua J, 1000, SP', 'Pix', 9999.00, 10);

INSERT INTO itemCarrinho_Tem (ID, Quantidade, fk_Carrinho_ID, fk_Produto_ID) VALUES
(1, '1', 1, 1),
(2, '1', 2, 4),
(3, '1', 3, 3),
(4, '1', 4, 6),
(5, '1', 5, 5),
(6, '1', 6, 2),
(7, '1', 7, 8),
(8, '1', 8, 10),
(9, '1', 9, 9),
(10, '1', 10, 7);

-- Listar todos os usuários e seus carrinhos

SELECT u.Nome, c.ID AS CarrinhoID, c.Valor, c.StatusPagamento, c.StatusEntrega
FROM Usuario u
JOIN Carrinho c ON u.ID = c.fk_Usuario_ID;

-- Listar os produtos que estão no carrinho de cada usuário

SELECT u.Nome AS Usuario, p.Nome AS Produto, ic.Quantidade, c.ID AS CarrinhoID
FROM itemCarrinho_Tem ic
JOIN Carrinho c ON ic.fk_Carrinho_ID = c.ID
JOIN Usuario u ON c.fk_Usuario_ID = u.ID
JOIN Produto p ON ic.fk_Produto_ID = p.ID;

-- Mostrar os produtos e suas respectivas peças (com composição)

SELECT pr.Nome AS Produto, pe.Nome AS Peca, cp.Quantidade
FROM composicaoProduto_tem cp
JOIN Produto pr ON cp.fk_Produto_ID = pr.ID
JOIN Pecas pe ON cp.fk_Pecas_ID = pe.ID;

-- Listar todos os carrinhos com valor acima de R$5000, mostrando o nome do usuário

SELECT u.Nome, c.ID AS CarrinhoID, c.Valor
FROM Carrinho c
JOIN Usuario u ON c.fk_Usuario_ID = u.ID
WHERE c.Valor > 5000;

-- Quantos itens cada usuário tem no carrinho

SELECT u.Nome, COUNT(ic.ID) AS TotalItens
FROM itemCarrinho_Tem ic
JOIN Carrinho c ON ic.fk_Carrinho_ID = c.ID
JOIN Usuario u ON c.fk_Usuario_ID = u.ID
GROUP BY u.Nome;

-- Listar todas as peças com estoque menor que 10

SELECT Nome, Marca, Estoque
FROM Pecas
WHERE CAST(Estoque AS INTEGER) < 10;

-- Mostrar os usuários e as formas de pagamento que eles utilizaram nos carrinhos

SELECT u.Nome, c.FormaPagamento
FROM Carrinho c
JOIN Usuario u ON c.fk_Usuario_ID = u.ID;

-- Listar as peças mais utilizadas nos produtos, mostrando quantas vezes cada peça aparece

SELECT p.Nome AS Peca, COUNT(*) AS VezesUsada
FROM composicaoProduto_tem cp
JOIN Pecas p ON cp.fk_Pecas_ID = p.ID
GROUP BY p.Nome;

-- Listar os usuários que possuem mais carrinhos registrados

SELECT u.Nome, COUNT(c.ID) AS TotalCarrinhos
FROM Carrinho c
JOIN Usuario u ON c.fk_Usuario_ID = u.ID
GROUP BY u.Nome
ORDER BY TotalCarrinhos DESC
LIMIT 5;

-- Listar todos os produtos no carrinho com os detalhes das peças que o compõem

SELECT u.Nome AS Usuario, pr.Nome AS Produto, pe.Nome AS Peca, cp.Quantidade AS QtdePecaNoProduto, ic.Quantidade AS QtdeProdutoNoCarrinho
FROM itemCarrinho_Tem ic
JOIN Carrinho c ON ic.fk_Carrinho_ID = c.ID
JOIN Usuario u ON c.fk_Usuario_ID = u.ID
JOIN Produto pr ON ic.fk_Produto_ID = pr.ID
JOIN composicaoProduto_tem cp ON pr.ID = cp.fk_Produto_ID
JOIN Pecas pe ON cp.fk_Pecas_ID = pe.ID;