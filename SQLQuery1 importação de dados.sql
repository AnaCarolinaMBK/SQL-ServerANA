CREATE DATABASE importacao_dados

USE importacao_dados

CREATE TABLE Tb_aluno(
id INT IDENTITY,
nome VARCHAR (90),
idade INT,
curso VARCHAR(90)
)


BULK INSERT Tb_aluno 
FROM 'C:\Users\ana.ccsantos86\Downloads\aluno.txt'
WITH (
     FIELDTERMINATOR = ';',
	 ROWTERMINATOR = '\n',
	 FIRSTROW = 2,
	 CODEPAGE = 'ACP'
	 --CODEPAGE = '65001' --caracteres especiais 
)

select * from Tb_aluno


CREATE TABLE Tb_professores(
id INT IDENTITY, 
nome VARCHAR (90),
disciplina VARCHAR (90),
telefone NVARCHAR(11)
)

BULK INSERT Tb_professores 
FROM 'C:\Users\ana.ccsantos86\Downloads\professores.txt'
WITH (
     FIELDTERMINATOR = ';',
	 ROWTERMINATOR = '\n',
	 FIRSTROW = 2,
	 CODEPAGE = '65001'
	 --CODEPAGE = '65001' --caracteres especiais 
)

SELECT * FROM Tb_professores



CREATE TABLE Tb_produto(
id INT IDENTITY,
nome VARCHAR (90),
quantidade INT,
preco DECIMAL (10,2)
)


BULK INSERT Tb_produto 
FROM 'C:\Users\ana.ccsantos86\Downloads\produtos.txt'
WITH (
     FIELDTERMINATOR = ';',
	 ROWTERMINATOR = '\n',
	 FIRSTROW = 2,
	 CODEPAGE = '65001'
	 --CODEPAGE = '65001' --caracteres especiais 
)

SELECT *FROM Tb_produto


CREATE TABLE Tb_municipio(
POSICAO VARCHAR(10),
REGIAO VARCHAR (50),
CODIGO_IBGE NVARCHAR(50),
MUNICIPIO VARCHAR (100),
UNIDADE_FEDERAL VARCHAR(50),
POPULACAO NVARCHAR(50),
CLASSIFICACAO VARCHAR (50)
)



BULK INSERT Tb_municipio
FROM 'C:\Users\ana.ccsantos86\Downloads\municipio importacao.txt'
WITH (
     FIELDTERMINATOR = ';',
	 ROWTERMINATOR = '\n',
	 FIRSTROW = 2,
	 CODEPAGE = '65001'
	 --CODEPAGE = '65001' --caracteres especiais 
)

SELECT * FROM Tb_municipio