CREATE DATABASE fib2025;

create table Amigos(
nome varchar(45),
idade int,
rua varchar(45),
cidade varchar(45),
cep varchar(45),
primary key (nome)
);

insert Amigos values ('Lucas', 19, 'Osvaldo caçador', 'Bauru', '17013280');
insert Amigos values ('Murilo', 19, 'Ouro verde', 'Bauru', '17055398');
insert Amigos values ('Daniel', 18, 'Jardim jussara', 'Bauru', '17044390');

select * from Amigos;


create table Compras(
id int identity not null,
nome varchar(45),
idade int,
cpf varchar(45),
rg varchar(45),
telefone varchar (45),
primary key (nome)
);

insert Compras values ('Lucas Pereira', 19, '43905570840', '597019964', '14997578344');
insert Compras values ('Ana Beatriz', 34, '27708899850', '238945678', '14998083464');
insert Compras values ('Paulo Cezar', 59, '3456986407', '789635815', '1499756876');

select * from Compras;


create table Emails(
id int identity not null,
emailcriado varchar(45),
senha varchar(45),
);

insert Emails values ('lucascavichiolo2006@gmail.com', 'lucas2006');
insert Emails values ('lucaspereira@gmail.com', 'lucas181818');
insert Emails values ('lucaspecavi@gmail.com', 'lu60018');

select * from Emails


create table alunos(
nome varchar(45),
idade int,
sexo varchar(45),
cpf varchar(14),
telefone varchar(45),
email varchar(45),
cidade varchar(45),
estado varchar(45),
curso varchar(45),
semestre int,
);


insert alunos values ('Lucas Pereira',19,'masculino','43905570840','14997578344','lucascavichiolo2006@gmail.com','Bauru','SP','TI','3');
insert alunos values ('Maria Candida',20,'feminino','39876546988','1495568854','mariacandida1986@gmail.com','Agudos','SP','Nutrição','5');
insert alunos values ('Ana Julia',20,'feminino','56756546988','1499754895','anajuliapereira@gmail.com','Jaú','SP','Engenharia','2');

select * from alunos


create table produtos (
id int identity primary key,
nome varchar(45),
preco decimal(8,2),
quantidade int,
categoria varchar(45),
data_cadastro date
);

insert into produtos values ('notebook', 3500.00, 10, 'informática', '2026-02-01');
insert into produtos values ('mouse', 50.00, 100, 'acessórios', '2026-02-05');
insert into produtos values ('teclado', 250.00, 50, 'acessórios', '2026-02-10');

select * from produtos 









