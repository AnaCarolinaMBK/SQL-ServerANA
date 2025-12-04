create database _SpotifyDSAna

--USE

use _SpotifyDSAna

--create cria uma tabela 

create table id_songs
(id int identity ,
nome varchar(100),
cantorbanda varchar(100),
datalancamento date,
estilo varchar(100),
album varchar (100)
)
--select 

select * from id_songs

--insert adicionar dados a uma tabela
 
 insert into id_songs (nome ,cantorbanda , datalancamento , estilo , album, duracao )
 values
('Losing My Religion' , 'R.E.M.' , '19-02-1991' , ' Rock Alternativo' , 'Out of Time' , '4:28'),
('Thiller' , 'Michael Jackkson' , '30-11-1982' , 'P&B' , 'Thiller', '5:57'),
('Stairway to Heaven' , 'Led Zeppelin' , '08-11-1971' , ' Folk Rock' , 'Led Zeppelin IV' , '8:02'),


--order by classifica os resultados de tabelaSQL

select * from id_songs
order by nome 

--LIKE -% para buscar um campo que comece com um deterninado valor ou letras 

select * from id_songs 
where nome LIKE 'A%'

--add uma coluna

alter table id_songS
add duracao time(0)

--update modificar ou atualizar dados existente/nao existente em uma tabela

update id_songs
set duracao = '00:01'
where id = 1

--------------------------- outro conteudo do mesmo tema-------------------

create table id_albuns(
id int identity,
artista varchar(50),
album varchar(50),
lancamento date,
qtd_musicas int,
genero varchar(50)
)

select * from id_albuns


insert into id_albuns(artista, album, lancamento, qtd_musicas, genero)
 values
 ('Nirvana', 'Nevermind', '1991', 8, 'Hard Rock/Folk Rock'),
 ('Adele', '21', '24-01-2011' , 11, 'Pop/Soul'),
 ('Blackpink', 'The Album' , '02-10-2020', 8 , 'Pop/Hip-Hop'),
 ('Blackpink', 'Born Pink' , '16-09-2022' , 8 ,'Pop/Rock'),
 ('Jennie', 'Ruby', '07-03-2025', 15, 'POP/R&B'),
 ('Rosé', 'Rosie', '06-11-2024', 12, 'Pop/kpop'),
 ('Jisoo', 'Amortege', '14-02-2025', 4, 'kpop/Pop'),
 ('Lisa', 'Alter Ego', '28-02-2025', 15, 'Pop/Rep'),
 ('Rosalia', 'Motomami', '18-03-2022', 16, 'Pop/Reggaeton'),
 ('SZA', 'SOS', '09-12-2022', 23, 'R&B/Soul'),
 ('Adele', '21', '24-01-2011' , 11, 'Pop/Soul')

 --

 select * from id_albuns
order by lancamento

--

select * from id_albuns 
where qtd_musicas LIKE '10%'

--

select * from id_albuns 
where genero LIKE '%Rock%'
