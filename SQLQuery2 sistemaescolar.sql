create database Sistema_Escolar

use Sistema_Escolar

-------------aluno----------

create table tb_aluno(
id_aluno int identity primary key,
nome_aluno varchar (100),
)

insert  into tb_aluno (nome_aluno)
values
('Ana Carolina'),
('Marcos'),
('Brenda')

-----------curso------------

create table tb_curso(
id_curso int primary key,
nome_curso varchar(100),
carga_horaria int
)

insert into tb_curso (id_curso, nome_curso, carga_horaria)
values
(1, 'Logística', 90),
(2, 'RH', 160),
(3 ,'DS', 120)

-------------professor----------

create table tb_professor(
id_professor int primary key,
nome varchar(100),
email varchar(100),
id_curso int, 
foreign key (id_curso) references tb_curso(id_curso)
)


----------------associativa---------

create table tb_associativa(
id_associativa int primary key,
id_aluno int, 
foreign key (id_aluno) references tb_aluno(id_aluno),
id_curso int,
foreign key (id_curso) references tb_curso(id_curso)
)


INSERT INTO tb_associativa (id_associativa, id_aluno, id_curso)
VALUES 
(3,2,2),
(2, 1,1),
(1, 3, 2)


select nome_aluno and nome_curso  from tb_aluno and tb_curso
where td_associativa =1
          

