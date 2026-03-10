-- 6) Criar tabela PAI 

create table fornecedor(
codfor int primary key,
nome varchar(50),
fone varchar(20)
);

-- 7) Criar tabela FILHO 

create table produtos(
codpro int primary key,
codfor int,
produto varchar(50),
preco decimal(10,2),
foreign key (codfor) references fornecedor(codfor)
);

-- 8) Inserir 2 registros no fornecedor 

insert into fornecedor values (1,'Fornecedor A','149999999');
insert into fornecedor values (2,'Fornecedor B','149888888');

-- 9) Inserir 3 registros na tabela produtos 

insert into produtos values (1,1,'Mouse',50);
insert into produtos values (2,1,'Teclado',120);
insert into produtos values (3,2,'Monitor',900);

-- 10) Tentar inserir produto sem PAI 

insert into produtos values (4,5,'Headset',200);

-- 11) Incluir fornecedor sem filho

insert into fornecedor values (3,'Fornecedor C','149777777');

-- 12) Tentar excluir tabela PAI 

drop table fornecedor;

-- 13) Tabela com PRIMARY KEY e UNIQUE

create table cliente(
codcli int primary key,
cpf varchar(14) unique,
nome varchar(50)
);

-- 14) Relacionamento entre PAI e FILHO com Primary key e UNIQUE 

create table pai(
id int primary key,
email varchar(50) unique
);

create table filho(
id int primary key,
email varchar(50) unique,
id_pai int,
foreign key (id_pai) references pai(id)
);

-- 15) Tabela com DEFAULT e CHECK

create table funcionario(
id int primary key,
nome varchar(50),
salario decimal(10,2) check (salario > 0),
cidade varchar(30) default 'Bauru'
);

-- 16) Tabela com TODAS as constraints

create table exemplo(
id int primary key,
cpf varchar(14) unique,
nome varchar(50) not null,
idade int check (idade >= 18),
cidade varchar(30) default 'Bauru'
);