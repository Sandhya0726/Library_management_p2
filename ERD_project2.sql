-- Library management system
create database zlibrary;

drop table if exists branch;
CREATE TABLE branch (
    branch_id VARCHAR(10),
    manager_id VARCHAR(10),
    branch_address VARCHAR(50),
    contact_no VARCHAR(10),
    PRIMARY KEY (branch_id)
);

 drop table if exists employee;
CREATE TABLE employee (
    emp_id VARCHAR(10),
    emp_name VARCHAR(30),
    position VARCHAR(15),
    salary VARCHAR(10),
    branch_id VARCHAR(10),
    PRIMARY KEY (emp_id)
);

drop table if exists books;
CREATE TABLE books (
    isbn VARCHAR(20),
    book_title VARCHAR(100),
    category VARCHAR(15),
    rental_price VARCHAR(10),
    status VARCHAR(10),
    author VARCHAR(20),
    publisher VARCHAR(20),
    primary key(isbn)
);

CREATE TABLE issued_status (
    issued_id VARCHAR(10),
    issued_member_id VARCHAR(10),
    issued_book_name VARCHAR(100),
    issued_date DATE,
    issued_book_isbn VARCHAR(20),
    issued_emp_id VARCHAR(10), 
    primary key(issued_id)
);

CREATE TABLE members (
    member_id VARCHAR(10),
    member_name VARCHAR(20),
    member_address VARCHAR(100),
    reg_date DATE, 
    primary key (member_id)
);


CREATE TABLE return_status (
    return_id VARCHAR(10),
    issued_id VARCHAR(10),
    return_book_name VARCHAR(50),
    return_date DATE,
    return_book_isbn VARCHAR(20),
    primary key (return_id)
);


-- Foreign keys
alter table issued_status
add constraint fk_members
foreign key (issued_member_id)
references members(member_id);

alter table issued_status
add constraint fk_books
foreign key (issued_book_isbn)
references books(isbn);

alter table issued_status
add constraint fk_employee
foreign key (issued_emp_id)
references employee(emp_id);

alter table employee
add constraint fk_branch
foreign key (branch_id)
references branch(branch_id);

alter table return_status
add constraint fk_issued_status
foreign key (issued_id)
references issued_status(issued_id);

