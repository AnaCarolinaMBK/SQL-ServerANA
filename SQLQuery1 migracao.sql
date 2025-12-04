CREATE DATABASE Migracao_Mysql

USE Migracao_Mysql


CREATE TABLE Tb_Endereco(
id_endereco INT IDENTITY PRIMARY KEY,
CEP CHAR(9),
lagradouro VARCHAR(90),
bairro VARCHAR (90),
cidade VARCHAR (90),
estado CHAR (2),
)


INSERT INTO Tb_Endereco(CEP, lagradouro, bairro, cidade, estado)
VALUES
('01001-000', 'Praça da Sé, 1', 'Sé', 'São Paulo', 'SP'),
('20040-010', 'Rua da Quitanda, 50', 'Centro', 'Rio de Janeiro', 'RJ'),
('30130-110', 'Avenida Afonso Pena, 1000', 'Centro', 'Belo Horizonte', 'MG'),
('70040-010', 'Esplanada dos Ministérios, Bloco A', 'Zona Cívico-Administrativa', 'Brasília', 'DF'),
('80010-320', 'Rua XV de Novembro, 400', 'Centro', 'Curitiba', 'PR'),
('88010-400', 'Rua Felipe Schmidt, 200', 'Centro', 'Florianópolis', 'SC'),
('40015-000', 'Avenida Sete de Setembro, 800', 'Centro', 'Salvador', 'BA'),
('64000-050', 'Rua Coelho Rodrigues, 120', 'Centro', 'Teresina', 'PI'),
('69005-020', 'Avenida Eduardo Ribeiro, 500', 'Centro', 'Manaus', 'AM'),
('66010-000', 'Travessa Padre Eutíquio, 300', 'Campina', 'Belém', 'PA');

SELECT * FROM Tb_Endereco

CREATE TABLE Tb_Cliente(
id_cliente INT IDENTITY PRIMARY KEY,
nome_cliente NVARCHAR(90),
CPF VARCHAR (14),
data_nasc DATE,
CEP INT,
numero VARCHAR(10),
complemento VARCHAR (20)
FOREIGN KEY (CEP) REFERENCES Tb_Endereco(id_endereco) 
)

INSERT INTO Tb_Cliente (nome_cliente, CPF, data_nasc, CEP, numero, complemento)
VALUES 
('Ana Beatriz Souza', '123.356.889-00', '1990-05-12', 1, '45', 'Apto 301'),
('Carlos Eduardo Lima', '239.567.890-11', '1985-08-23', 2, '120', 'Casa'),
('Fernanda Oliveira Santos', '345.678.901-22', '1992-02-14', 3, '980', 'Bloco B, Apto 15'),
('João Pedro Almeida', '456.789.012-33', '1978-12-01', 4, '15', 'Sala 102'),
('Mariana Ribeiro Costa', '567.890.123-44', '1999-09-09', 5, '400', 'Apto 21'),
('Gabriel Martins Silva', '678.901.294-55', '2001-06-25', 6, '255', 'Fundos'),
('Laura Mendes Pereira', '789.012.395-66', '1988-03-17', 7, '800', 'Casa 2'),
('Ricardo Torres Nunes', '890.123.056-77', '1995-07-30', 8, '120', 'Apto 202'),
('Patrícia Gomes Rocha', '901.234.567-88', '1983-11-11', 9, '500', 'Bloco C'),
('Thiago Araújo Barros', '012.345.978-99', '2000-04-05', 10, '300', 'Casa');



CREATE TABLE Tb_Produto(
id_produto INT IDENTITY PRIMARY KEY,
nome_produto VARCHAR(30),
descricao_produto VARCHAR (90),
unid_medida VARCHAR(2),
estoque_atual INT,
estoque_min INT,
estoque_max int,
valor DECIMAL(10,2)
)

INSERT INTO Tb_Produto (nome_produto, descricao_produto, unid_medida, estoque_atual, estoque_min, estoque_max, valor)
VALUES
('Arroz Tipo 1 5kg', 'Arroz branco tipo 1, pacote de 5kg', 'UN', 120, 30, 300, 25.90),
('Feijão Carioca 1kg', 'Feijão tipo carioca, pacote de 1kg', 'UN', 85, 20, 200, 9.50),
('Açúcar Refinado 1kg', 'Açúcar branco refinado, pacote de 1kg', 'UN', 200, 50, 400, 4.80),
('Café Torrado e Moído 500g', 'Café tradicional torrado e moído, pacote de 500g', 'UN', 60, 15, 150, 12.70),
('Óleo de Soja 900ml', 'Óleo vegetal de soja refinado, garrafa de 900ml', 'UN', 150, 40, 300, 7.30),
('Leite Integral 1L', 'Leite integral UHT, caixa de 1 litro', 'UN', 100, 25, 250, 5.80),
('Macarrão Espaguete 500g', 'Macarrão tipo espaguete, pacote de 500g', 'UN', 95, 20, 200, 4.50),
('Farinha de Trigo 1kg', 'Farinha de trigo branca sem fermento, pacote de 1kg', 'UN', 180, 40, 350, 6.20),
('Sabão em Pó 1kg', 'Sabão em pó multiuso para roupas, pacote de 1kg', 'UN', 70, 15, 150, 13.90),
('Detergente Líquido 500ml', 'Detergente líquido neutro, frasco de 500ml', 'UN', 200, 50, 400, 2.80),
('Sabonete Neutro 90g', 'Sabonete de uso diário com fragrância suave, barra de 90g', 'UN', 250, 50, 500, 2.50),
('Shampoo Anticaspa 400ml', 'Shampoo anticaspa com extrato de alecrim, frasco de 400ml', 'UN', 80, 20, 150, 15.90),
('Amaciante de Roupas 2L', 'Amaciante concentrado com perfume de lavanda, frasco de 2 litros', 'UN', 60, 15, 120, 11.50),
('Papel Higiênico 12 rolos', 'Papel higiênico folha dupla, pacote com 12 rolos', 'UN', 110, 30, 250, 18.90),
('Desinfetante Floral 2L', 'Desinfetante com fragrância floral, frasco de 2 litros', 'UN', 90, 25, 200, 7.80),
('Biscoito Recheado 130g', 'Biscoito sabor chocolate com recheio cremoso, pacote de 130g', 'UN', 220, 50, 400, 3.70),
('Refrigerante Cola 2L', 'Refrigerante sabor cola, garrafa de 2 litros', 'UN', 150, 30, 300, 9.90),
('Suco de Laranja 1L', 'Suco natural de laranja integral, caixa de 1 litro', 'UN', 130, 25, 250, 6.50),
('Manteiga 200g', 'Manteiga com sal, pote de 200g', 'UN', 75, 15, 150, 10.20),
('Queijo Mussarela 1kg', 'Queijo tipo mussarela fatiado, embalagem de 1kg', 'KG', 45, 10, 100, 42.00);

SELECT * FROM Tb_Produto

CREATE TABLE Tb_pedido(
id_pedido INT PRIMARY KEY,
data_pedido DATE,
data_entrega DATE,
ID_cliente int,
FOREIGN KEY (ID_cliente) REFERENCES Tb_Cliente (id_cliente)
)

INSERT INTO Tb_pedido (id_pedido, data_pedido, data_entrega, ID_cliente)
VALUES
(1, '2025-10-01', '2025-10-01', 1),
(2, '2025-10-02', '2025-10-02', 2),
(3, '2025-10-03', '2025-10-03', 3),
(4, '2025-10-04', '2025-10-04', 4),
(5, '2025-10-05', '2025-10-05', 5),
(6, '2025-10-06', '2025-10-06', 6),
(7, '2025-10-07', '2025-10-07', 7),
(8, '2025-10-08', '2025-10-08', 8),
(9, '2025-10-09', '2025-10-09', 9),
(10, '2025-10-10', '2025-10-10', 10);


INSERT INTO Tb_pedido (id_pedido, data_pedido, data_entrega, ID_cliente)
VALUES
(11, '2025-10-11', '2025-10-15', 1),
(12, '2025-10-12', '2025-10-16', 2),
(13, '2025-10-13', '2025-10-17', 3),
(14, '2025-10-14', '2025-10-18', 4),
(15, '2025-10-15', '2025-10-19', 5),
(16, '2025-10-16', '2025-10-20', 6),
(17, '2025-10-17', '2025-10-21', 7),
(18, '2025-10-18', '2025-10-22', 8),
(19, '2025-10-19', '2025-10-23', 9),
(20, '2025-10-20', '2025-10-24', 10);

SELECT * FROM Tb_pedido	



SELECT 
    p.id_pedido,
    p.data_pedido,
    p.data_entrega,
    c.nome_cliente
FROM 
    Tb_pedido p
LEFT JOIN 
    Tb_Cliente c ON p.ID_cliente = c.id_cliente;

-------TABELA ITEM PEDIDO-------

CREATE TABLE Item_pedido(
qtd INT,
ID_produto INT,
ID_pedido int,
valor DECIMAL (10,2),
FOREIGN KEY (ID_produto) REFERENCES Tb_Produto(id_produto),
FOREIGN KEY(ID_pedido) REFERENCES Tb_pedido(id_pedido)
)

INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(2, 1, 1, 25.90),
(1, 2, 1, 9.50),
(3, 3, 1, 4.80),
(1, 4, 1, 12.70),
(2, 5, 1, 7.30),
(4, 6, 2, 5.80),
(2, 7, 2, 4.50),
(1, 8, 2, 6.20),
(2, 9, 2, 13.90),
(3, 10, 2, 2.80),
(5, 11, 3, 2.50),
(2, 12, 3, 15.90),
(1, 13, 3, 11.50),
(3, 14, 3, 18.90),
(1, 15, 3, 7.80),
(4, 16, 4, 3.70),
(3, 17, 4, 9.90),
(2, 18, 4, 6.50),
(1, 19, 4, 10.20),
(2, 20, 4, 42.00),
(2, 2, 5, 9.50),
(1, 3, 5, 4.80),
(2, 5, 5, 7.30),
(1, 8, 5, 6.20),
(3, 10, 5, 2.80),
(3, 1, 6, 25.90),
(2, 4, 6, 12.70),
(4, 6, 6, 5.80),
(2, 7, 6, 4.50),
(1, 9, 6, 13.90);
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(3, 11, 7, 2.50),
(2, 12, 7, 15.90),
(1, 14, 7, 18.90),
(5, 16, 7, 3.70),
(2, 18, 7, 6.50);

-- Pedido 8
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(1, 2, 8, 9.50),
(3, 5, 8, 7.30),
(2, 8, 8, 6.20),
(4, 10, 8, 2.80),
(1, 15, 8, 7.80);

-- Pedido 9
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(2, 13, 9, 11.50),
(3, 14, 9, 18.90),
(2, 17, 9, 9.90),
(1, 19, 9, 10.20),
(1, 20, 9, 42.00);

-- Pedido 10
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(1, 1, 10, 25.90),
(2, 3, 10, 4.80),
(2, 6, 10, 5.80),
(1, 9, 10, 13.90),
(1, 12, 10, 15.90);

INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(2, 1, 11, 25.90),
(1, 2, 11, 9.50),
(3, 3, 11, 4.80),
(1, 4, 11, 12.70),
(2, 5, 11, 7.30);

-- Pedido 12
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(4, 6, 12, 5.80),
(2, 7, 12, 4.50),
(1, 8, 12, 6.20),
(2, 9, 12, 13.90),
(3, 10, 12, 2.80);

-- Pedido 13
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(5, 11, 13, 2.50),
(2, 12, 13, 15.90),
(1, 13, 13, 11.50),
(3, 14, 13, 18.90),
(1, 15, 13, 7.80);

-- Pedido 14
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(4, 16, 14, 3.70),
(3, 17, 14, 9.90),
(2, 18, 14, 6.50),
(1, 19, 14, 10.20),
(2, 20, 14, 42.00);

-- Pedido 15
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(2, 2, 15, 9.50),
(1, 3, 15, 4.80),
(2, 5, 15, 7.30),
(1, 8, 15, 6.20),
(3, 10, 15, 2.80);

-- Pedido 16
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(3, 1, 16, 25.90),
(2, 4, 16, 12.70),
(4, 6, 16, 5.80),
(2, 7, 16, 4.50),
(1, 9, 16, 13.90);

-- Pedido 17
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(3, 11, 17, 2.50),
(2, 12, 17, 15.90),
(1, 14, 17, 18.90),
(5, 16, 17, 3.70),
(2, 18, 17, 6.50);

-- Pedido 18
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(1, 2, 18, 9.50),
(3, 5, 18, 7.30),
(2, 8, 18, 6.20),
(4, 10, 18, 2.80),
(1, 15, 18, 7.80);

-- Pedido 19
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(2, 13, 19, 11.50),
(3, 14, 19, 18.90),
(2, 17, 19, 9.90),
(1, 19, 19, 10.20),
(1, 20, 19, 42.00);

-- Pedido 20
INSERT INTO Item_pedido (qtd, ID_produto, ID_pedido, valor) VALUES
(1, 1, 20, 25.90),
(2, 3, 20, 4.80),
(2, 6, 20, 5.80),
(1, 9, 20, 13.90),
(1, 12, 20, 15.90);

SELECT * FROM Item_pedido 



--------VISUALISAR DADOS--------

SELECT
  p.id_pedido,
  p.data_pedido,
  p.data_entrega,
  c.nome_cliente,
  ip.qtd,
  pr.nome_produto,
  ip.valor,
  (ip.qtd * ip.valor) AS total_item
FROM
  Tb_pedido p
JOIN
  Tb_Cliente c ON p.ID_cliente = c.id_cliente
JOIN
  Item_pedido ip ON p.id_pedido = ip.ID_pedido
JOIN
  Tb_Produto pr ON ip.ID_produto = pr.id_produto

-------- TOTAL GASTO DE CADA CLIENTE---------

  SELECT
  c.nome_cliente,
  SUM(ip.qtd * ip.valor) AS total_gasto
FROM
  Tb_Cliente c
JOIN
  Tb_pedido p ON c.id_cliente = p.ID_cliente
JOIN
  Item_pedido ip ON p.id_pedido = ip.ID_pedido
GROUP BY
  c.nome_cliente
ORDER BY
  total_gasto DESC;




----  QUESTOES PEDIDAS 1

SELECT * FROM  Tb_Cliente 
WHERE data_nasc BETWEEN '1960-01-01' AND '1990-12-31'


--------2 MES 
 SELECT 
    FORMAT(data_nasc, 'MM') AS mes_nascimento,
    COUNT(*) AS total_clientes
FROM 
    Tb_Cliente
GROUP BY 
    FORMAT(data_nasc, 'MM')
ORDER BY 
    total_clientes DESC



  --------3 
SELECT
 MONTH(data_pedido) Mes, COUNT(*) total_pedidos
 from Tb_pedido
 GROUP BY 
 MONTH(data_pedido)



 -------4
  SELECT  MIN (valor) AS PRECO_MINIMO 
  FROM Item_pedido
  ---- teste1
  SELECT 
  p.id_pedido,
  c.nome_cliente,
  ip.valor AS preco_minimo
FROM 
  Item_pedido ip
JOIN 
  Tb_pedido p ON ip.ID_pedido = p.id_pedido
JOIN 
  Tb_Cliente c ON p.ID_cliente = c.id_cliente
WHERE 
  ip.valor = (SELECT MIN(valor) FROM Item_pedido);

  ------teste2

SELECT 
  pr.nome_produto,
  c.nome_cliente,
  ip.valor AS preco_minimo
FROM 
  Item_pedido ip
JOIN 
  Tb_Produto pr ON ip.ID_produto = pr.id_produto
JOIN 
  Tb_pedido p ON ip.ID_pedido = p.id_pedido
JOIN 
  Tb_Cliente c ON p.ID_cliente = c.id_cliente
WHERE 
  ip.valor = (SELECT MIN(valor) FROM Item_pedido);



  --------teste 3
  SELECT TOP 1
  p.id_pedido,
  c.nome_cliente,
  SUM(ip.qtd * ip.valor) AS total_pedido
FROM
  Tb_pedido p
JOIN
  Tb_Cliente c ON p.ID_cliente = c.id_cliente
JOIN
  Item_pedido ip ON p.id_pedido = ip.ID_pedido
WHERE
  p.id_pedido IN (1, 2, 3, 4, 5)
GROUP BY
  p.id_pedido,
  c.nome_cliente
ORDER BY
  total_pedido ASC;