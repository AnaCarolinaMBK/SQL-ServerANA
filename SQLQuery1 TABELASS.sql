CREATE DATABASE Biblioteca_USP

USE Biblioteca_USP


CREATE TABLE tb_Livros(
id_livro INT PRIMARY KEY,
titulo VARCHAR (100),
autor VARCHAR (100),
ano_publicado INT,
genero VARCHAR (50),
disponivel INT
)
GO


CREATE TABLE tb_cliente (
id_cliente INT PRIMARY KEY,
nome VARCHAR (100),
telefone VARCHAR (20),
email VARCHAR (20),
)
GO


CREATE TABLE tb_emprestimos (
id_emprestimo INT PRIMARY KEY IDENTITY,
id_livro INT,
id_cliente INT,
data_emprestimo DATE,
data_devolucao DATE
FOREIGN KEY (id_livro) REFERENCES  tb_Livros(id_livro),
FOREIGN KEY (id_cliente) REFERENCES tb_cliente (id_cliente)
)
GO


CREATE TABLE tb_devolucao (
id_devolucao INT PRIMARY KEY IDENTITY,
data_devolucao DATE,
id_emprestimo INT,
FOREIGN KEY (id_emprestimo) REFERENCES tb_emprestimos (id_emprestimo)
)
GO

INSERT INTO tb_Livros (id_livro, titulo, autor, ano_publicado, genero, disponivel)
VALUES
     (2, 'O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943, 'Infantil', 1),
     (3, '1984', 'George Orwell', 1949, 'Distopia', 1),
     (4, 'A Revolução dos Bichos', 'George Orwell', 1945, 'Sátira', 1),
     (5, 'Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997, 'Fantasia', 3);


	 SELECT * FROM tb_Livros

INSERT INTO tb_cliente (id_cliente, nome, telefone, email)
VALUES 
      (2, 'Rafael Oliveira', '21987124433', 'rafael34a@gmail.com'),
      (3, 'Carla Mendes', '31996547788', 'carla890@gmail.com'),
      (4, 'Paulo Santos', '41995231102', 'paulo009@gmail.com'),
      (5, 'Beatriz Souza', '51994873355', 'beatriz123@gmail.com');

	  SELECT * FROM tb_cliente

