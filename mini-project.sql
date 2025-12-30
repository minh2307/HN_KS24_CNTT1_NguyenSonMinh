drop table reader;
drop table book;
drop table borrow;

create table reader (
	reader_id int not null auto_increment primary key,
    reader_name varchar(100) not null,
    phone varchar(15) unique,
    register_date date default (CURRENT_DATE)
);

create table book (
	book_id int primary key,
    book_title varchar(150) not null,
    author varchar(100),
    publish_year int check (publish_year >= 1900)
);

create table borrow (
	reader_id int,
    book_id int, 
    borrow_date date default (CURRENT_DATE),
    return_date date
);

alter table reader
add column email varchar(100) unique;

alter table book 
modify author varchar(150);

alter table borrow
add check (return_date IS NULL OR return_date >= borrow_date);

insert into reader (reader_id, reader_name, phone, email, register_date) 
values 
	(1,"Nguyễn Văn An","0901234567","an.nguyen@gmail.com",'2024-09-01'),
    (2,'Trần Thị Bình','0912345678','binh.tran@gmail.com','2024-09-05'),
    (3,'Lê Minh Châu','0923456789','chau.le@gmail.com','2024-09-10');

insert into book (book_id, book_title, author, publish_year)
values 
	(101,'Lập trình C căn bản','Nguyễn Văn A',2018),
    (102,'Cơ sở dữ liệu','Trần Thị B',2020),
    (103,'Lập trình Java','Lê Minh C',2019),
    (104,'Hệ quản trị MySQL','Phạm Văn D',2021);
    
insert into borrow (reader_id, book_id, borrow_date, return_date)
values 
	(1,101,'2024-09-15',NULL),
    (1,102,'2024-09-15','2024-09-25'),
    (2,103,'2024-09-18',NULL);
    
    
update borrow 
set return_date = '2024-10-01'
where reader_id  = 1;

UPDATE book
SET publish_year = 2023
WHERE publish_year >= 2021;

DELETE FROM borrow
WHERE borrow_date < '2024-09-18';

SELECT * FROM reader;

SELECT * FROM book;

SELECT * FROM borrow;
