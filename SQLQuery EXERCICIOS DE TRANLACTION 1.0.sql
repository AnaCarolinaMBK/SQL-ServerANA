 CREATE DATABASE Exercicios_Transaction

 USE Exercicios_Transaction

 CREATE TABLE Controle_Atualizcao(
 id INT IDENTITY PRIMARY KEY,
 nome VARCHAR (90),
 cargo VARCHAR (500),
 salario DECIMAL (10,2)
 )

 INSERT INTO Controle_Atualizcao ( nome, cargo, salario)
 VALUES
 ('Ana Souza', 'Gerente de Vendas', 8500.00),
('Bruno Lima', 'Analista de Sistemas', 6200.00),
('Carla Mendes', 'Assistente Administrativo', 3500.00),
('Diego Rocha', 'Técnico de Suporte', 4200.00),
('Fernanda Alves', 'Coordenadora de RH', 7800.00);

BEGIN TRAN 
UPDATE Controle_Atualizcao SET salario = 5000.00 WHERE nome = 'Ana Souza';
UPDATE Controle_Atualizcao SET salario = 5000.00 WHERE nome = 'Bruno Lima';
UPDATE Controle_Atualizcao SET salario = 5000.00 WHERE nome = 'Carla Mendes';
UPDATE Controle_Atualizcao SET salario = 5000.00 WHERE nome = 'Diego Rocha';
UPDATE Controle_Atualizcao SET salario = 5000.00 WHERE nome = 'fernanda Alves';

COMMIT

SELECT * FROM Controle_Atualizcao 
 

BEGIN TRAN 
UPDATE Controle_Atualizcao SET salario = 5000 WHERE nome = 'Ana Souza';
UPDATE Controle_Atualizcao SET salario = 5000 WHERE nome = 'Bruno Lima';
UPDATE Controle_Atualizcao SET salario = 5000 WHERE nome = 'Carla Mendes';
UPDATE Controle_Atualizcao SET salario = 5000 WHERE nome = 'Diego Rocha';
UPDATE Controle_Atualizcao SET salario = 5000 WHERE nome = 'fernanda Alves';


ROLLBACK

---------- ATIVIDADE EXERCICIO INTERMEDIARIO------


CREATE TABLE Contas1(
Id INT IDENTITY PRIMARY KEY,
nome VARCHAR (90),
nome_banco VARCHAR (90),
saldo DECIMAL (10,2)
)

CREATE TABLE Transferencias(
Id INT IDENTITY PRIMARY KEY,
contasId INT FOREIGN KEY REFERENCES Contas(Id),
conta_origem VARCHAR(90),
conta_destino VARCHAR(90),
valor decimal (10,2)
)


INSERT INTO Contas (nome, nome_banco, saldo)
VALUES
('Lucas Pereira', 'Banco do Brasil', 2500.75),
('Mariana Silva', 'Caixa Econômica Federal', 3890.40),
('João Oliveira', 'Bradesco', 1750.00),
('Camila Santos', 'Itaú', 4825.30),
('Ricardo Almeida', 'Santander', 920.10)

SELECT * FROM Contas

BEGIN TRANSACTION Transferencia;

DECLARE @Transferencia DECIMAL(10,2) = 200.00;
DECLARE @SaldoJoao DECIMAL(10,2);

SET @SaldoJoao = (SELECT saldo FROM Contas WHERE nome = 'João Oliveira');

IF @SaldoJoao >= @Transferencia
BEGIN
 -- Debita João
    UPDATE Contas
    SET saldo = saldo - @Transferencia
    WHERE nome = 'João Oliveira';

-- Credita Mariana
    UPDATE Contas
    SET saldo = saldo + @Transferencia
    WHERE nome = 'Mariana Silva';

-- Registra a transferência
    INSERT INTO Transferencias (contasId, conta_origem, conta_destino, valor)
    VALUES (
        (SELECT Id FROM Contas WHERE nome = 'João Oliveira'),
        'João Oliveira',
        'Mariana Silva',
        @Transferencia
    );

    COMMIT;
    PRINT 'Transferência realizada com sucesso!';
END


ELSE
BEGIN
    ROLLBACK;
    PRINT 'Saldo insuficiente. Operação cancelada.';
END;


SELECT * FROM Contas
SELECT * FROM Tranferencias

-------------- ATIVIDADE EXERCICIO DESAFIO------

CREATE TABLE Produto(
Id_produto INT IDENTITY PRIMARY KEY,
nome VARCHAR(90),
estoque INT
)

CREATE TABLE Venda(
Id_venda INT IDENTITY PRIMARY KEY,
cliente VARCHAR(90),
data_venda DATE
)


CREATE TABLE Itemvendido(
Id INT IDENTITY PRIMARY KEY,
VendaId INT FOREIGN KEY REFERENCES Venda(ID_venda),
ProdutoId INT FOREIGN KEY REFERENCES Produto(Id_Produto),
qtd int
)

INSERT INTO Produto (nome, estoque)
VALUES
('Notebook Dell Inspiron 15', 0),
('Mouse Gamer Redragon', 10),
('Teclado Mecânico Logitech', 3),
('Monitor LG 24"', 0),
('Headset HyperX Cloud II', 15),
('Cadeira Gamer ThunderX3', 10),
('Impressora HP Deskjet 2776', 12),
('HD Externo Seagate 1TB', 18),
('Pendrive Kingston 64GB', 60),
('Smartphone Samsung Galaxy A15', 22);



INSERT INTO Venda (cliente, data_venda)
VALUES
('João Silva', '2025-10-28'),
('Maria Oliveira', '2025-10-29'),
('Carlos Souza', '2025-10-30');

 


INSERT INTO Itemvendido (VendaId, ProdutoId, qtd)
VALUES
(1, 1, 1), -- Venda 1: Notebook Dell Inspiron 15
(1, 2, 2),  -- Mouse Gamer Redragon
(1, 9, 3),  -- Pendrive Kingston 64GB
(2, 4, 1), -- Venda 2: Monitor LG 24"
(2, 5, 1),  -- Headset HyperX Cloud II
(3, 10, 1), -- Venda 3: Smartphone Samsung Galaxy A15
(3, 8, 1);


SELECT 
    Id_venda AS Codigo_Venda,
    cliente AS Nome_Cliente,
    data_venda AS Data_da_Venda
FROM Venda;


DECLARE @VendaId INT = 2;

BEGIN TRAN

IF EXISTS (
  SELECT 1
  FROM Itemvendido i
  JOIN Produto p ON p.Id_produto = i.ProdutoId
  WHERE i.VendaId = @VendaId
  AND i.qtd > p.estoque
)
BEGIN 
	 PRINT 'ERRO: Estoque insuficiente para um ou mais produtos. ';
	 ROLLBACK 
END

    
ELSE 
BEGIN 
    UPDATE p 
	SET p.estoque = p.estoque - i.qtd
	FROM Produto p
	JOIN Itemvendido i ON p.Id_produto = i.ProdutoId
	WHERE I.VendaId = @VendaId

	COMMIT;
	PRINT 'PEDIDO REALIZADO COM SUCESSO!';
END

SELECT * FROM Produto
SELECT * FROM Itemvendido





-----------DESAFIO 2

CREATE TABLE Livros(
Id_livro INT IDENTITY PRIMARY KEY,
titulo VARCHAR (100),
ator VARCHAR (100),
qtd_disponivel int
)


CREATE TABLE Emprestimo(
Id_emprestimo INT IDENTITY PRIMARY KEY,
aluno VARCHAR (100),
livroId INT FOREIGN KEY REFERENCES Livros(Id_livro),
data_emprestimo DATETIME DEFAULT GETDATE() 
)

INSERT INTO Livros (titulo, ator, qtd_disponivel)
VALUES
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 5),
('Dom Casmurro', 'Machado de Assis', 1),                 
('1984', 'George Orwell', 0);


BEGIN TRAN;

DECLARE @LivroId INT = (SELECT Id_livro FROM Livros WHERE titulo = '1984');
DECLARE @EstoqueAtual INT;


SET @EstoqueAtual = (SELECT qtd_disponivel FROM Livros WHERE Id_livro = @LivroId);


IF @EstoqueAtual > 0
BEGIN

    INSERT INTO Emprestimo (aluno, livroId, data_emprestimo)
    VALUES ('João Silva', @LivroId, GETDATE());


    UPDATE Livros
    SET qtd_disponivel = qtd_disponivel - 1
    WHERE Id_livro = @LivroId;

    COMMIT;
    PRINT 'Empréstimo realizado com sucesso!';

END
ELSE
BEGIN
    ROLLBACK ;
    PRINT 'Nenhum exemplar disponível. Operação cancelada.';
END;

select * from Emprestimo
select * from Livros