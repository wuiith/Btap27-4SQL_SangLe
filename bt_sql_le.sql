create database bookworm;
use bookworm;

create table authors (
    id int auto_increment primary key,
    full_name varchar(255) not null,
    birth_year int,
    nationality varchar(100)
);

create table books (
    id int auto_increment primary key,
    book_name varchar(255) not null,
    category varchar(100),
    author_id int,
    price decimal(10,2) not null default 0 check (price >= 0),
    publish_year int,
    constraint fk_books_authors 
    foreign key (author_id) 
    references authors(id)
);

create table customers (
    id int auto_increment primary key,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
    phone varchar(20) not null unique,
    registration_date date
);

-- authors
insert into authors (full_name, birth_year, nationality) values
('nguyen nhat anh', 1955, 'viet nam'),
('agatha christie', 1890, 'anh'),
('dale carnegie', 1888, 'my');

-- books
insert into books (book_name, category, author_id, price, publish_year) values
('mat biec', 'van hoc', 1, 50000, 1990),
('toi thay hoa vang tren co xanh', 'van hoc', 1, 60000, 2010),
('sherlock holmes', 'trinh tham', 2, 70000, 1920),
('an mang tren chuyen tau toc hanh phuong dong', 'trinh tham', 2, 80000, 1934),
('dac nhan tam', 'ky nang', 3, 90000, 1936),
('quang ganh lo di va vui song', 'ky nang', 3, 85000, 1948),
('ngay xua co mot chuyen tinh', 'van hoc', 1, 55000, 1987),
('bi mat cua hanh phuc', 'ky nang', 3, 75000, 1950);

-- customers
insert into customers (full_name, email, phone) values
('nguyen van a', 'a@gmail.com', '0900000001'),
('tran thi b', 'b@gmail.com', '0900000002'),
('le van c', 'c@gmail.com', '0900000003'),
('pham thi d', 'd@gmail.com', '0900000004'),
('hoang van e', 'e@gmail.com', '0900000005');

-- test trung email
insert into customers (full_name, email, phone) values
('nguoi moi', 'a@gmail.com', '0999999999');

-- ket qua:
-- loi do email bi unique, he thong chan khong cho insert du lieu trung

-- 1. sach trinh tham co gia < 100000
select * from books
where category = 'trinh tham'
and price < 100000;

-- 2. khach hang dung email google
select * from customers
where email like '%@gmail.com';

-- 3. top 3 sach dat nhat
select * from books
order by price desc
limit 3;

-- 4. giam 10% gia sach truoc 2020
update books
set price = price * 0.9
where publish_year < 2020;
