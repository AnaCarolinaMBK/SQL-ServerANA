create database _escolaDSana

use _escolaDSana

create table id_Prof(
id_professor int primary key,
nome_professor varchar(70),
disciplina varchar(70),
email varchar(70)
)

select * from id_Prof


insert into id_Prof(id_professor,nome_professor, disciplina, email)
 values
 (1, 'Jeralda Arlinda Conceição', 'Português', 'JeraldaConceição@Professor.educacao.sp.gov.br'),
 (2, 'Marlucia Durval Ribeira', 'Matematica', 'MarluciaRibeira@Professor.educacao.sp.gov.br'),
 (3, 'Estevão Manuel Carvalho Solza', 'Geográfia', 'EstevãoSolza@Professor.educacao.sp.gov.br')



insert into id_Prof(id_professor,nome_professor, disciplina, email)
 values
  (3, 'Estevão Manuel Carvalho Solza', 'Geográfia', 'EstevãoSolza@Professor.educacao.sp.gov.br')