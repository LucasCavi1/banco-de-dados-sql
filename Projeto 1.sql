create database lucas_e_murilo;

create table alunos(
nome  varchar(45),
idade int);

insert into alunos values('Lucas',18);]
select * from alunos

Create table produtos(
IdProduto int,
produto varchar(45),
preco decimal (7,2),
quantidade int,
unidade varchar(45),
cor varchar(45),
tamanho int,
marca varchar(45),
fornecedor varchar(45),
validade date,
);

select * from produtos;
insert into produtos values (1, 'Macarrão', 1000.00, 50, 'massas', 'amarelo',  10, 'Marca maria', 'Confiança', '20/03/2026');
insert into produtos values (1, 'maça', 2000.00, 20, 'frutas', 'vermelho',  20, 'fruta', 'Confiança', '01/04/2026');
insert into produtos values (1, 'banana', 3000.00, 40, 'frutas', 'amarelo',  30, 'frutas', 'Confiança', '10/03/2026');

create table clientes(
ID int,
nome varchar(45),
cidade varchar(45),
bairro varchar(45),
CPF varchar(45),
RG varchar(45),
telefone varchar(45),
email varchar(45)
);

select * from clientes;
insert into clientes values ( 53165, 'Lucas', 'Bauru', 'Vila das rosas', '10000000', '100000000', '9999999', 'lucas@gmail.com');
insert into clientes values ( 50000, 'Paulo', 'Agudos', 'Ponte', '20000000', '20000000', '88888888', 'Paulo@outlook.com.br');

