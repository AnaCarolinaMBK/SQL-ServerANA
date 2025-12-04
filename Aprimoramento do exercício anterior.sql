--Aprimoramento do exercício anterior
--Criar o banco de dados
CREATE DATABASE senacmelhorado;
--Selecionar o banco de dados
USE senacmelhorado;

--(DDL (Data Definition Language)) 
--CREATE, ALTER, DROP
--Criar a tabela de cliente
CREATE TABLE tb_cliente(
	cpf CHAR(11) PRIMARY KEY,
	nome_cliente VARCHAR(50),
	data_nasc    DATE
);

--Criar a tabela de produto
CREATE TABLE tb_produto (
	id_produto INT IDENTITY PRIMARY KEY,
	nome_produto VARCHAR(50),
	validade     DATE,
	quant_estoque INT,
	valor        DECIMAL(10,2)
);

--Criar a tabela de vendas 
CREATE TABLE tb_vendas(
	Id_venda INT IDENTITY PRIMARY KEY,
	FK_id_cliente CHAR(11),
	FK_id_produto INT,
	quant_vendas INT,
	preco_total DECIMAL(10,2),
	data_venda DATE,
	FOREIGN KEY (FK_id_cliente) REFERENCES tb_cliente(cpf),
	FOREIGN KEY (FK_id_produto) REFERENCES tb_produto(id_produto)
);

--Inserir os produtos
INSERT INTO tb_produto (nome_produto, validade, quant_estoque, valor)
VALUES ('Notebook', '08/10/2030', 30, 2850.99),
 	   ('Smartphone', '15/07/2031', 50, 3299.90),
	   ('Tablet', '22/03/2030', 40, 1899.00),
	   ('Monitor LED 24"', '30/09/2030', 25, 899.50),
	   ('Impressora Multifuncional', '10/11/2031', 15, 749.99),
	   ('Fone de Ouvido Bluetooth', '01/01/2030', 60, 199.90),
	   ('Caixa de Som Portátil', '05/05/2030', 35, 299.90),
	   ('Smartwatch', '18/12/2031', 20, 1249.00),
	   ('HD Externo 1TB', '28/02/2031', 30, 359.90),
	   ('Teclado Mecânico RGB', '14/06/2030', 45, 429.99);

--Selecionar os dados
SELECT * FROM tb_produto

-- Inserir os clientes
INSERT INTO tb_cliente (cpf, nome_cliente, data_nasc)
VALUES ('12345678901', 'Jizuindinho Lismoeira', '01/01/1940'),
       ('23456789012', 'Zé Ruela', '15/03/1985'),
       ('34567890123', 'Maria Cascadura', '22/07/1990'),
       ('45678901234', 'Tonhão Maromba', '30/11/1978'),
       ('56789012345', 'Chiquinho Bagre', '05/06/1982'),
       ('67890123456', 'Tati Furacão', '17/09/1995'),
       ('78901234567', 'Ramon Pancada', '12/12/1988'),
       ('89012345678', 'Bebel Sem Noção', '23/05/1992'),
       ('90123456789', 'Juca Tatu', '08/08/1980'),
       ('01234567890', 'Lurdinha Desce até o Chão', '29/02/1984'),
       ('11223344556', 'Zé Bob Esponja', '10/10/1975'),
       ('22334455667', 'Marilene Trambiqueira', '19/04/1993'),
       ('33445566778', 'Nico Caloteiro', '03/03/1987'),
       ('44556677889', 'Olívia Sem Noção', '27/07/1991'),
       ('66778899001', 'Quésia Nenhuma Noção', '21/09/1979'),
       ('77889900112', 'Rafinha Mandrake', '06/06/1986'),
       ('88990011223', 'Sabrine Bagaceira', '15/12/1994'),
       ('99001122334', 'Tiaguinho Lelé da Cuca', '11/11/1989'),
       ('00112233445', 'Vana Sem Freio', '25/10/1990');

--Selecionar os dados
SELECT * FROM tb_cliente

-- Inserir as vendas
INSERT INTO tb_vendas (FK_id_cliente, FK_id_produto, quant_vendas, preco_total,	data_venda)
VALUES('01234567890',10, 7, 1300, '08/10/2025'),
('77889900112',1, 9, 500, '01/10/2025'),
('56789012345',2, 4, 900, '02/10/2025'),
('34567890123',10, 5, 400, '04/10/2025'),
('23456789012',2, 3, 200, '08/09/2025'),
('11223344556',5, 1, 30, '30/05/2025'),
('44556677889',6, 87, 10, '24/07/2025'),
('33445566778',7, 22, 40, '22/02/2025')

-- Consultar a venda
SELECT * FROM tb_vendas

-- Nova estrutura, pq nóis é bão, vamo melhorá! Daqui pra frente!!!
--Criar a tabela de cliente
CREATE TABLE tb_clienteNew(
	cpf CHAR(11) PRIMARY KEY,
	nome_cliente VARCHAR(50),
	data_nasc    DATE,
	email        VARCHAR(50),
	cep          CHAR(8),
	numero       VARCHAR(10),
	complemento  VARCHAR(40),
	telefone     CHAR(11)
);

--Criar a tabela de produto
CREATE TABLE tb_produtoNew (
	id_produto    INT IDENTITY PRIMARY KEY,
	nome_produto  VARCHAR(50),
	validade      DATE,
	quant_estoque INT,
	valor         DECIMAL(10,2),
	data_entrada  DATE,
	lote          VARCHAR(10)
);

--Criar a tabela de cabeçalho da venda
CREATE TABLE tb_vendacabec(
	nota_fiscal INT IDENTITY PRIMARY KEY,
	data_venda  DATETIME,
	cpf_cliente CHAR(11),
	nome_vendedor VARCHAR(50),
	FOREIGN KEY (cpf_cliente) REFERENCES tb_clienteNew(cpf)
);

CREATE TABLE tb_itensvendidos(
	nota_fiscal INT,
	id_produto INT,
	quant_vendas INT,
	preco_unitario decimal(10,2),
	FOREIGN KEY(nota_fiscal) REFERENCES tb_vendacabec(nota_fiscal),
	FOREIGN KEY(id_produto) REFERENCES  tb_produtoNew(id_produto)
);

-- Inserir dados do cliente
INSERT INTO tb_clienteNew (cpf, nome_cliente, data_nasc,
	                       email, cep, numero, complemento,
						   telefone)
VALUES ('98765432101', 'Emengarda Oinho', '06/07/1999', 
        'oinho@gmail.com', '06756040', '128', '','11984829849'),
       ('12345678901', 'Marcos Costa', '06/02/1981', 
        'marksous@gmail.com', '06756030', '78', '','11984829243')

-- Inserir dados dos produtos
INSERT INTO tb_produtoNew (nome_produto, validade, quant_estoque, 
                           valor,data_entrada, lote)
VALUES ('Mouse','01/01/2035', 1000, 198.84, '09/10/2025', '12333'),
       ('Computador','01/01/2030', 100, 2450.67, '09/10/2025', '123')

-- Selecionar os dados
SELECT * FROM tb_produtoNew

-- Atualizar o preço
UPDATE tb_produtoNew SET valor = 2780.99
WHERE id_produto = 1

-- Inserir dados Cabeçalho da venda
INSERT INTO tb_vendacabec (data_venda, cpf_cliente, nome_vendedor)
VALUES ('09/10/2025 10:32:00', '98765432101','Jascricreide Ojoinha');

-- Selecionar os dados
SELECT * FROM tb_vendacabec

-- Inserir os itens de venda
INSERT INTO tb_itensvendidos(nota_fiscal, id_produto, quant_vendas,
							 preco_unitario)
VALUES (2, 2, 6, (SELECT valor FROM tb_produtoNew 
                  WHERE id_produto = 2)) 

-- Selecionar os dados
SELECT * FROM tb_itensvendidos

-- Vamos brincar?
SELECT nota_fiscal, id_produto, 
quant_vendas * preco_unitario as total
FROM tb_itensvendidos
WHERE nota_fiscal = 2

SELECT nota_fiscal, SUM(quant_vendas * preco_unitario) as total_nota
FROM tb_itensvendidos
WHERE nota_fiscal = 2
GROUP BY nota_fiscal

SELECT nota_fiscal, id_produto, quant_vendas * preco_unitario as total,
       (SELECT SUM(quant_vendas * preco_unitario) as total_nota
        FROM tb_itensvendidos
        WHERE nota_fiscal = 2) as total_da_nota
FROM tb_itensvendidos
WHERE nota_fiscal = 2


