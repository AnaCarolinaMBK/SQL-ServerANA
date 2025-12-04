create database _ProdutoDSana

--use

USE _ProdutoDSana

--create

create table tb_vendas(
id int identity primary key,
produto varchar (20),
qtd int,
preco decimal(10,2)
)

insert into tb_vendas(produto, qtd, preco)
 values
('Lápis', 10, '1.50'),
('Caderno', 5, '10.00'),
('Lápis', 7, '1.50'),
('Caneta', 3, '2.00'),
('Caderno', 2, '10.00')
 

select * FROM tb_vendas

---------------outro problema produto----------

create table tb_cliente (
id int identity primary key,
nome varchar(100),
email varchar(100)
)


insert into tb_cliente(nome, email)
 values
 ('Jeralda Arlinda Conceição', 'JeraldaConceição@gmail.com.br'),
 ('Marlucia Durval Ribeira', 'MarluciaRibeira@gmail.com.br')


 select * from tb_cliente


 --------------tabela produto--------

create table tb_pedidos(
id_pedido int primary key,
data_pedido date,
valor decimal(10,2),
id_cliente int, 
Id_vendas int, 
foreign key (id_cliente) references tb_cliente(id),
foreign key(Id_vendas) references tb_vendas(id)
)


insert into tb_pedidos(id_pedido, data_pedido, valor, id_cliente, Id_vendas)
 values
 (1,'22-10-2025', 10.90, 1, 2)



 select * from tb_pedidos


select nome  from tb_cliente
where id in
           (select id from tb_pedidos
            where id = 2)

SELECT produto from tb_vendas 
where 

