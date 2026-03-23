-- 1) Criando o banco de dados
create database aula5;

-- 2) Criando a tabela
create table produtos(
codigo int primary key,
produto varchar(30),
preco int,
qtidade int,
validade date
);

-- 3) Inserindo 5 produtos
insert into produtos values (1,'Pneu',200,1,'2006-10-18');
insert into produtos values (2,'Volante',500,4,'2020-09-20');
insert into produtos values (3,'Tapete',50,1,'2026-10-18');
insert into produtos values (4,'Retrovisor',1000,1,'2020-10-25');
insert into produtos values (5,'Porta',600,1,'2027-12-15');

select * from produtos;

-- 4) Criando a tabela produtos2
create table produtos2(
codigo int identity primary key,
produto varchar(30),
preco int
);

-- 5) Importando dados da tabela produtos
insert into produtos2 (produto, preco)
select produto, preco from produtos;

select * from produtos;
select * from produtos2;

--6) Criando a tabela produto3
create table produtos3(
codigo int primary key,
produto varchar(30),
preco int,
qtidade int,
validade date
);

--7) importandando o banco de dados
insert into produtos3 (codigo,produto, preco,qtidade,validade)
select codigo,produto,preco,qtidade,validade from produtos;

select * from produtos
select * from produtos3

-- 8) Criando tabela produtos4
create table produtos4(
codigo int primary key,
produto varchar(30),
preco int,
qtidade int,
validade date
);

-- 9) Importando produtos
insert into produtos4 (codigo, produto, preco, qtidade, validade)
select codigo, produto, preco, qtidade, validade
from produtos
where preco < 100;

select * from produtos
select * from produtos4

-- 10) Atualizando a tabela produtos
update produtos
set preco = preco / 2
where qtidade > 100;

select * from produtos

--11) Alterar os dados preci e valdidade
update produtos
set preco = 0
where validade < GETDATE();

select * from produtos

--12) Mudando o nome dos produtos
update produtos
set produto = 'NESCAU';

select * from produtos

--13) Importando os dados de uma das tabelas temporárias
insert into produtos
select codigo, produto, preco, qtidade, validade
from produtos3;

select * from produtos;


--14) Alterar o preço para 100 dos produtos com código entre 2 e 4
update produtos
set preco = 100
where codigo >= 2 and codigo <= 4;

select * from produtos;


--15) Alterar a validade dos produtos com quantidade > 0
update produtos
set validade = '2025-12-31'
where qtidade > 0;

select * from produtos;


--16) Dropar as tabelas produtos2, produtos3 e produtos4
drop table produtos2;
drop table produtos3;
drop table produtos4;


--17) Acrescentar o campo marca
alter table produtos
add marca varchar(20) not null;

--outra tentativa com tamanho diferente
alter table produtos
alter column marca varchar(30) null;


--18) Diminuir o campo marca
alter table produtos
alter column marca varchar(15);


--19) Deletar o campo preco
alter table produtos
drop column preco;


--20) Deletar SOMENTE os registros da tabela produtos
delete from produtos;

select * from produtos;













