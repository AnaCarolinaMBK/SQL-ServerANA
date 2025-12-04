create database _CineDSana

--USE

USE _CineDSana 

-- CREATE

create table id_filmesana(
id int identity,
titulo varchar(70),
diretor varchar(70),
genero varchar(70),
ano int,
classificacao varchar(70)
)


--select

select * from id_filmesana


--insert

insert into id_filmesana (titulo ,diretor , genero , ano , classificacao)
 values
 ('O poeroso chefão' , 'Francis Ford Coppola' , 'Crime/Drama' , 1972 , '16 anos'),
 ('A viagem de Chihiro' , 'Hayao Miyazaki' , 'Animção/Fantasia' , 2001 , 'livre'),
 ('Pulp Fiction' , 'Quentin Tarantino' , 'Crime/Drama' , 1994 , ' 18 anos'),
 ('A Origem' , 'Chistopher Nolan' , 'Ficção/Ação' , 2010 , '14 anos'),
 ('Parasita' , 'Bong Joon-ho' , 'Thriller/Drama' , 2019 , '16 anos'),
 ('La La Land:Cantando Estações' , 'Damien Chazelle' , 'Musical/Romance' , 2016 , '12 anos')