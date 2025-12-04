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