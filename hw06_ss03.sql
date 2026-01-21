-- Tạo database LibraryDB
create database librarydb;

-- Tạo schema library
create schema library;

-- Tạo bảng Books trong schema library
create table library.books (
    book_id integer primary key,
    title varchar(255) not null,
    author varchar(255) not null,
    published_year integer,
    available boolean default true
);

-- Tạo bảng Members trong schema library
create table library.members (
    member_id integer primary key,
    name varchar(255) not null,
    email varchar(255) unique not null,
    join_date date default current_date
);