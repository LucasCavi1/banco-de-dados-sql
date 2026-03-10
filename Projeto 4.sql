create database bancodedados;

drop table colegas
create table colegas(
idcol	int			identity,
cpf		varchar(20) unique,	
nome	varchar(40)	not null,
cidade	varchar(30)	default 'Santa Cruz do Rio Pardo',
idade	int 		default 16,
sexo	varchar(1)	check(upper(sexo)='M' or upper(sexo)='F') 
primary key (idcol)
);

________________________________----------------------------------------------____________________________
                                               --Resposta--

insert into colegas values ('23223','Ana Luisa','Piratininga',23,'F')
insert into colegas values ('1111','Lucas','Sao Paulo',18,'M')
insert into colegas values ('45345','Areta','Bauru',8,'F')

--1
alter table colegas
add telefone varchar(30) null;
alter table colegas
add email varchar(50) null;

--2
alter table colegas 
drop column telefone
alter table colegas 
drop column email

--3
alter table colegas
alter column cidade varchar(40);

alter table colegas
alter column nome varchar(30);

--4
delete from colegas
select * from colegas

--5
drop table colegas

--6
drop database bancodedados













________________________________----------------------------------------------____________________________
