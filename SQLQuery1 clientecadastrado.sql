create database Clientes_Cadastros

use Clientes_Cadastros
-------------cadastro-----------

create table tb_cadastro(
id_cliente int identity primary key,
nome_cliente varchar(100),
cpf varchar(14),
);
go
-----------------estado----------

create table tb_estado(
id_estado int primary key,
estado varchar (100),
UF VARCHAR (2)
);
go
--------------endereco------------

create table tb_endereco(
id_endereco int primary key,
logradouro varchar(10),
cidade varchar(100),
cid varchar (50),
id_estado int, 
foreign key (id_estado) references tb_estado(id_estado)
);
go
---------------associativa---------

create table tb_associativa(
id int primary key,
numero int,
id_cliente int, 
foreign key (id_cliente) references tb_cadastro(id_cliente),
id_endereco int,
foreign key (id_endereco) references tb_endereco(id_endereco)
)


select * from tb_associativa


