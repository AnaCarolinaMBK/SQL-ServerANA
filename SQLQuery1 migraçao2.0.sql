CREATE DATABASE migracao_atividade3
 
USE migracao_atividade3
 
CREATE TABLE tbl_endereco (
id INT IDENTITY,
cep INT PRIMARY KEY,
logradouro VARCHAR (90),
bairro VARCHAR (50),
cidade VARCHAR (50),
estado CHAR(2)
)
 
CREATE TABLE tbl_cliente (
cod_cliente INT IDENTITY PRIMARY KEY,
nome_cliente VARCHAR (45),
cpf VARCHAR (11),
data_nasc DATE,
cep INT,
numero VARCHAR(10),
complemento VARCHAR (20),
FOREIGN KEY (cep) REFERENCES tbl_endereco (cep)
)
 
CREATE TABLE tbl_pedido (
cod_pedido INT IDENTITY PRIMARY KEY,
data_pedido DATE,
data_entrega DATE,
cod_cliente INT,
FOREIGN KEY (cod_cliente) REFERENCES tbl_cliente (cod_cliente)
)
 
CREATE TABLE tbl_produto (
cod_produto INT IDENTITY PRIMARY KEY,
nome_produto VARCHAR (100),
desc_produto VARCHAR (100),
unid_medida VARCHAR (2),
estoque_atual INT,
estoque_min INT,
estoque_max INT,
valor DECIMAL (10,2)
)
 
CREATE TABLE tbl_itempedido (
qtde INT IDENTITY PRIMARY KEY,
i_cod_pedido INT,
i_cod_produto INT,
i_valor DECIMAL (10,2),
FOREIGN KEY (i_cod_pedido) REFERENCES tbl_pedido (cod_pedido),
FOREIGN KEY (i_cod_produto) REFERENCES tbl_produto (cod_produto)
)
 
INSERT INTO tbl_endereco (cep, logradouro, bairro, cidade, estado)
VALUES 
(12345001, 'Rua lolix serafim não e de jesus', 'pedrinha ', 'São Paulo', 'SP'),
(04567210, 'Avenida das Palmeiras', 'Jardim Florido', 'Campinas', 'SP'),
(68990302, 'Rua João das Neves', 'Centro', 'Macapá', 'AP'),
(30123400, 'Travessa Belo Horizonte', 'Savassi', 'Belo Horizonte', 'MG'),
(69058120, 'Rua das Andorinhas', 'Flores', 'Manaus', 'AM'),
(88032090, 'Avenida das Gaivotas', 'Ingleses', 'Florianópolis', 'SC'),
(50710340, 'Rua Professor Lima', 'Cordeiro', 'Recife', 'PE'),
(72320105, 'Quadra 15 Conjunto B', 'Taguatinga', 'Brasília', 'DF'),
(40020350, 'Ladeira do Carmo', 'Pelourinho', 'Salvador', 'BA'),
(64019120, 'Rua Piauí do Norte', 'Mocambinho', 'Teresina', 'PI');
 
SELECT * FROM tbl_cliente
 
INSERT INTO tbl_cliente (nome_cliente, cpf, data_nasc, cep, numero, complemento)
	VALUES
	('Cledinho da Rocha', '1234567809', '1980-03-11', 12345001, '140', 'Ap 102 Bloco 120'),
	('Mariana dos Santos', '23456789012', '1995-07-22', 04567210,'78' , 'Casa 2'),
	('Carlos Pereira Lima', '34567890123', '1988-11-15', 68990302,'89' , 'Fundos'),
	('Ana Luiza Oliveira', '45678901234', '2000-05-09', 30123400, '130', 'Apto 301'),
	('João Victor Mendes', '56789012345', '1992-08-30', 69058120, '69', 'Bloco A'),
	('Patrícia Gomes Silva', '67890123456', '1985-12-01', 88032090,'56', 'Casa 1'),
	('Felipe Andrade Souza', '78901234567', '1999-04-17', 50710340, '89', 'Apto 12'),
	('Laura Cristina Freitas', '89012345678', '2001-09-25', 72320105, '78', 'Bloco B'),
	('Rogério Matos Filho', '90123456789', '1983-06-10', 40020350,'09' , 'Casa 5'),
	('Beatriz Rocha Nunes', '01234567890', '1997-03-19', 64019120,'67' , 'Cobertura');
 
INSERT INTO tbl_produto (nome_produto, desc_produto, unid_medida, estoque_atual, estoque_max, estoque_min, valor)
VALUES
('PC', 'pc com um i7, 16GB RAM, 500GB SSD', 'un', 69, 500, 10, 1900.00),
('Notebook', 'notebook com i5, 8GB RAM, 256GB SSD', 'un', 45, 300, 5, 2500.00),
('Monitor', 'monitor LED 24 polegadas Full HD', 'un', 80, 400, 20, 900.00),
('Teclado', 'teclado mecânico RGB switch azul', 'un', 120, 600, 30, 350.00),
('Mouse', 'mouse gamer 7200 DPI com RGB', 'un', 150, 700, 40, 180.00),
('Impressora', 'impressora multifuncional Wi-Fi jato de tinta', 'un', 30, 200, 5, 1200.00),
('HD Externo', 'HD externo 1TB USB 3.0', 'un', 60, 250, 10, 400.00),
('SSD', 'SSD 480GB SATA III', 'un', 75, 300, 15, 350.00),
('Gabinete', 'gabinete gamer com vidro temperado', 'un', 40, 150, 5, 600.00),
('Fonte', 'fonte 650W 80 Plus Bronze', 'un', 55, 200, 10, 450.00);
 
INSERT INTO tbl_pedido (data_pedido, data_entrega, cod_cliente)
VALUES
('2025-10-23', '2025-10-30', 1),
('2025-10-24', '2025-10-31', 2),
('2025-10-25', '2025-11-01', 3),
('2025-10-26', '2025-11-02', 4),
('2025-10-27', '2025-11-03', 5),
('2025-10-28', '2025-11-04', 6),
('2025-10-29', '2025-11-05', 7),
('2025-10-30', '2025-11-06', 8),
('2025-10-31', '2025-11-07', 9),
('2025-11-01', '2025-11-08', 10);
 
INSERT INTO tbl_itempedido (i_cod_pedido, i_cod_produto, i_valor)
VALUES
(1, 8, '350.50'),
(1, 10, '450.00'),
(1, 9, '600.00'),
(1, 4, '350.00'),
(1, 5, '180.00'),
(2, 1, '1900.00'),
(2, 2, '2500.00'),
(2, 3, '900.00'),
(2, 4, '350.00'),
(2, 5, '180.00'),
(3, 6, '1200.00'),
(3, 7, '400.00'),
(3, 8, '350.00'),
(3, 9, '600.00'),
(3, 10, '450.00'),
(4, 1, '1900.00'),
(4, 3, '900.00'),
(4, 5, '180.00'),
(4, 7, '400.00'),
(4, 9, '600.00'),
(5, 2, '2500.00'),
(5, 4, '350.00'),
(5, 6, '1200.00'),
(5, 8, '350.00'),
(5, 10, '450.00'),
(6, 1, '1900.00'),
(6, 2, '2500.00'),
(6, 5, '180.00'),
(6, 9, '600.00'),
(6, 10, '450.00'),
(7, 3, '900.00'),
(7, 4, '350.00'),
(7, 6, '1200.00'),
(7, 8, '350.00'),
(7, 9, '600.00'),
(8, 1, '1900.00'),
(8, 5, '180.00'),
(8, 6, '1200.00'),
(8, 7, '400.00'),
(8, 10, '450.00'),
(9, 2, '2500.00'),
(9, 3, '900.00'),
(9, 5, '180.00'),
(9, 7, '400.00'),
(9, 8, '350.00'),
(10, 1, '1900.00'),
(10, 2, '2500.00'),
(10, 3, '900.00'),
(10, 4, '350.00'),
(10, 10, '450.00');
 
SELECT * FROM tbl_itempedido
 
SELECT 
    c.nome_cliente,
    p.nome_produto,
    i.i_valor,
    i.qtde
FROM tbl_itempedido i
JOIN tbl_pedido ped ON i.i_cod_pedido = ped.cod_pedido
JOIN tbl_cliente c ON ped.cod_cliente = c.cod_cliente
JOIN tbl_produto p ON i.i_cod_produto = p.cod_produto;
 
SELECT 
    c.nome_cliente,
    SUM(i.i_valor) AS total_gasto
FROM tbl_itempedido i
JOIN tbl_pedido ped ON i.i_cod_pedido = ped.cod_pedido
JOIN tbl_cliente c ON ped.cod_cliente = c.cod_cliente
GROUP BY c.nome_cliente
ORDER BY total_gasto DESC;
 

 -----CLIENTES NASCIDOS ENTRE 60/90

SELECT * FROM tbl_cliente
WHERE data_nasc BETWEEN '1960-01-01' AND '1990-12-31'
 
 -------MES DE MAIS CLIENTES NASCIDOS

SELECT 
    FORMAT(data_nasc, 'MM') AS mes_nascimento,
    COUNT(*) AS total_clientes
FROM 
    tbl_cliente
GROUP BY 
    FORMAT(data_nasc, 'MM')
ORDER BY 
    total_clientes DESC;

------MES MAIS VENDIDO
 
SELECT 
FORMAT (data_pedido, 'MM') AS mes_pedido,
COUNT(*) AS total_vendas 
FROM 
tbl_pedido
GROUP BY
FORMAT (data_pedido, 'MM')
ORDER BY
total_vendas DESC

------PREÇO MINIMO VENDIDO

SELECT MIN(valor) AS preco_minimo
FROM tbl_produto

------PREÇO MINIMO VENDIDO

  SELECT 
  p.cod_pedido,
  c.nome_cliente,
  ip.i_valor AS preco_minimo
FROM 
  tbl_itempedido ip
JOIN 
  tbl_pedido p ON ip.i_cod_pedido = p.cod_pedido
JOIN 
  tbl_cliente c ON p.cod_cliente = c.cod_cliente
WHERE 
  ip.i_valor = (SELECT MIN(i_valor) FROM tbl_itempedido)

  -----CODIGO PRODUTO MAIS VENDIDO

  SELECT nome_produto, SUM(valor) AS preco_maximo, SUM(cod_produto) AS codigo
FROM tbl_produto
GROUP BY nome_produto
-----TOTAL ESTOQUE / VALOR TOTAL ESTOQUE
  
SELECT nome_produto, valor, SUM(estoque_atual) AS total_estoque, SUM(valor * estoque_atual) valor_total_estoque
FROM tbl_produto
GROUP BY nome_produto,valor 

------ESTOQUE MEDIO 

SELECT 
    cod_produto,
    (estoque_min + estoque_max) AS estoque_medio
FROM tbl_produto;

-------ESTOQUE MEDIO 
SELECT
    cod_produto,
    nome_produto,
    estoque_min,
    estoque_max,
    ROUND((estoque_min + estoque_max) / 2.0, 2) AS estoque_medio
FROM tbl_produto;

-------ESTOQUE TOTAL 

SELECT SUM (estoque_atual) AS ESTOQUE_TOTAL
from tbl_produto