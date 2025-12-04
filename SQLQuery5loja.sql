create database Dados_Venda

use Dados_Venda

create table tb_vendas(
id_vendas int identity primary key,
nome_cliente varchar(100),
nome_produto varchar (100),
qtd int,
preco_total decimal(10,2),
data_venda date 
)
 
 select * from tb_vendas

insert into tb_vendas(nome_cliente ,nome_produto , qtd , preco_total, data_venda )
 values
 ('Marlucia Alves Brito', 'Tênis', 2, 130.90, '04-10-2025'),
 ('Josimundo mercurio', 'Calça', 3, 360.99, '06-09-2025'),
 ('Durival Almeida', 'moletom', 2, 240.66, '04-10-2025'),
 ('Alice Murisoca', 'Têñis', 4, 270.80, '09-09-2025'),
 ('Carlos Adão Nevis', 'Notebook', 1, 2900.90, '07-10-2025'),
 ('Markins Da Serra', 'Calça', 5, 601.65, '05-10-2025'),
 ('Murilo Gabriel', 'Bermuda', 4, 200.00, '06-09-2025'),
 ('Jurandir Carlos', 'Meia' , 10, 40.59, '22-09-2025'),
 ('Brenda Almeida', 'Camiseta', 6, 300.90, '04-09-2025'),
 ('Witoria Conceição', 'Paleta de Sombra', 3, 55.90, '30-09-2025')


select * from tb_vendas 
where nome_produto = 'Calça'
or  nome_cliente = 'Tênis'

---- Between utilizao para filtrar registros dentro de um intervalo  Não esqueça quer fitar usar BETWEEN

select * from tb_vendas
where qtd between 2 and 3 


select * from tb_vendas
where nome_cliente = 'Alice'
or nome_produto = 'Tênis'


select * from tb_vendas
where nome_cliente = 'Carlos'
and nome_produto = 'Notbook'