# Library_management_p2
An intermediate and advanced analysis on library-management system

## Project Overview

**Project Title**: Library Management System  


This project demonstrates the implementation of a Library Management System using SQL. It includes creating and managing tables, performing CRUD operations, and executing advanced SQL queries. The goal is to showcase skills in database design, manipulation, and querying.


## Objectives

1. **Set up the Library Management System Database**: Create and populate the database with tables for branches, employees, members, books, issued status, and return status.
2. **CRUD Operations**: Perform Create, Read, Update, and Delete operations on the data.
3. **CTAS (Create Table As Select)**: Utilize CTAS to create new tables based on query results.
4. **Advanced SQL Queries**: Develop complex queries to analyze and retrieve specific data.

## Project Structure

### 1. Database Setup

- **Database Creation**: Created a database named `zlibrary`.
- **Table Creation**: Created tables for branches, employees, members, books, issued status, and return status. Each table includes relevant columns and relationships.

```sql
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
```

### 2. CRUD Operations

- **Create**: Inserted sample records into the `books` table.
- **Read**: Retrieved and displayed data from various tables.
- **Update**: Updated records in the `employee` table.
- **Delete**: Removed records from the `members` table as needed.

**Task 1. Create a New Book Record**
-- "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"

```sql
INSERT INTO books(isbn, book_title, category, rental_price, status, author, publisher)
VALUES('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');
SELECT * FROM books;
```
**Task 2: Update an Existing Member's Address**

```sql
UPDATE members
SET member_address = '125 Oak St'
WHERE member_id = 'C103';
```

**Task 3: Delete a Record from the Issued Status Table**
-- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.

```sql
DELETE FROM issued_status
WHERE   issued_id =   'IS121';
```

**Task 4: Retrieve All Books Issued by a Specific Employee**
-- Objective: Select all books issued by the employee with emp_id = 'E101'.
```sql
SELECT * FROM issued_status
WHERE issued_emp_id = 'E101'
```


**Task 5: List Members Who Have Issued More Than One Book**
-- Objective: Use GROUP BY to find members who have issued more than one book.

```sql
SELECT
    issued_emp_id,
    COUNT(*)
FROM issued_status
GROUP BY 1
HAVING COUNT(*) > 1
```

### 3. CTAS (Create Table As Select)

- **Task 6: Create Summary Tables**: Used CTAS to generate new tables based on query results - each book and total book_issued_cnt**

```sql
create table issued_books as
select issued_book_name, count(*) as no_of_issued  from issued_status group by issued_book_name;
select * from issued_books;
```


### 4. Data Analysis & Findings

The following SQL queries were used to address specific questions:

Task 7. **Retrieve All Books in a Specific Category**:

```sql
SELECT * FROM books
WHERE category = 'Classic';
```

8. **Task 8: Find Total Rental Income by Category**:

```sql
select category, sum(rental_price) as total_rental_price from books group by category order by 2 desc;
```

9. **List Members Who Registered in the Last 180 Days**:
```sql
select * from members where reg_date >= '2024-05-01'-'interval 180 day';
```

10. **List Employees with Their Branch Manager's Name and their branch details**:

```sql
select a.branch_id, branch_address, a.emp_id, a.emp_name, a.position, a.salary, b.manager_id, c.emp_name from employee a join branch b 
on a.branch_id=b.branch_id join employee c on b.manager_id=c.emp_id;
```

Task 11. **Create a Table of Books with Rental Price Above a Certain Threshold**:
```sql
CREATE TABLE expensive_books AS
SELECT * FROM books
WHERE rental_price > 7.00;
```

Task 12: **Retrieve the List of Books Not Yet Returned**
```sql
SELECT * FROM issued_status as ist
LEFT JOIN
return_status as rs
ON rs.issued_id = ist.issued_id
WHERE rs.return_id IS NULL;
```

## Advanced SQL Operations

**Task 13: Identify Members with Overdue Books**  
Write a query to identify members who have overdue books (assume a 30-day return period). Display the member's_id, member's name, book title, issue date, and days overdue.

```sql
SELECT 
    c.member_id,
    c.member_name,
    b.issued_book_name,
    issued_date,
    return_date,
    ABS(DATEDIFF(CURRENT_DATE(), issued_date)) as days_overdue
FROM
    return_status a
        RIGHT JOIN
    issued_status b ON a.issued_id = b.issued_id
        JOIN
    members c ON b.issued_member_id = c.member_id
WHERE
    return_date IS NULL;
```


**Task 14: Update Book Status on Return**  
Write a query to update the status of books in the books table to "Yes" when they are returned (based on entries in the return_status table).


```sql
drop procedure if exists return_book_updates;
DELIMITER $$
create procedure return_book_updates(in p_return_id varchar(10), in p_issued_id varchar(10),in p_return_date date ,in p_return_book_isbn varchar(20))
begin
declare v_book_name varchar(100);
select book_title into v_book_name from books where isbn=p_return_book_isbn;
insert into return_status(return_id,issued_id,return_book_name,return_date,return_book_isbn)
values(p_return_id, p_issued_id,v_book_name,p_return_date,p_return_book_isbn);
update books
set status='yes'
where isbn=p_return_book_isbn;

END$$
DELIMITER ;

-- testing the result
call return_book_updates("RS119", "IS135",current_date(),"978-0-307-58837-1");

select * from books where isbn="978-0-307-58837-1";
select * from issued_status where issued_book_isbn="978-0-307-58837-1";
select * from return_status where issued_id="IS135";
```




**Task 15: Branch Performance Report**  
Create a query that generates a performance report for each branch, showing the number of books issued, the number of books returned, and the total revenue generated from book rentals.

```sql
CREATE TABLE branch_report AS SELECT a.branch_id,
    COUNT(c.issued_id) AS total_book_issued,
    COUNT(return_id) AS total_book_returned,
    SUM(rental_price) AS tota_revenue FROM
    branch a
        JOIN
    employee b ON a.branch_id = b.branch_id
        LEFT JOIN
    issued_status c ON b.emp_id = c.issued_emp_id
        LEFT JOIN
    return_status d ON c.issued_id = d.issued_id
        JOIN
    books e ON c.issued_book_isbn = e.isbn
GROUP BY branch_id;

```

**Task 16: CTAS: Create a Table of Active Members**  
Use the CREATE TABLE AS (CTAS) statement to create a new table active_members containing members who have issued at least one book in the last 2 months.

```sql

CREATE TABLE active_members
AS
SELECT * FROM members
WHERE member_id IN (SELECT 
                        DISTINCT issued_member_id   
                    FROM issued_status
                    WHERE 
                        issued_date >= CURRENT_DATE - INTERVAL '2 month'
                    )
;

SELECT * FROM active_members;

```


**Task 17: Find Employees with the Most Book Issues Processed**  
Write a query to find the top 3 employees who have processed the most book issues. Display the employee name, number of books processed, and their branch.

```sql
SELECT 
    branch_id, emp_name, most_issued
FROM
    (SELECT 
        issued_emp_id, COUNT(issued_id) AS most_issued
    FROM
        issued_status
    GROUP BY issued_emp_id
    ORDER BY most_issued DESC) t
        JOIN
    employee e ON t.issued_emp_id = e.emp_id
ORDER BY most_issued DESC;
```

**Task 18: Identify Members Issuing High-Risk Books**  
Write a query to identify members who have issued books more than twice with the status "damaged" in the books table. Display the member name, book title, and the number of times they've issued damaged books.    


**Task 19: Stored Procedure**
Objective:
Create a stored procedure to manage the status of books in a library system.
Description:
Write a stored procedure that updates the status of a book in the library based on its issuance. The procedure should function as follows:
The stored procedure should take the book_id as an input parameter.
The procedure should first check if the book is available (status = 'yes').
If the book is available, it should be issued, and the status in the books table should be updated to 'no'.
If the book is not available (status = 'no'), the procedure should return an error message indicating that the book is currently not available.

```sql
delimiter $$
create procedure issuing_book(in p_issued_id varchar(10),in p_issued_member_id varchar(10)
,in p_issued_book_isbn varchar(20),in p_issued_emp_id varchar(10))
begin
 declare v_status varchar(10);
 declare v_book_name varchar(100);
select status,book_title into v_status,v_book_name from books where isbn=p_issued_book_isbn;
if v_status="yes" then 
insert into issued_status(issued_id, issued_member_id, issued_book_name,issued_date,issued_book_isbn, issued_emp_id)
values (p_issued_id,p_issued_member_id,v_book_name,current_date, p_issued_book_isbn,p_issued_emp_id);
select concat("Your book is issued successfully") as message;
update books
set status="no"
where isbn=p_issued_book_isbn;
else
select concat("Sorry, the book is failed to get issued") as message;
end if;
end$$
delimiter ;

-- testing the procedure
select * from books;
select* from issued_status;
-- 978-0-06-440055-8
call issuing_book("IS141","C109","978-0-06-440055-8","E102");
```



**Task 20: Create Table As Select (CTAS)**
Objective: Create a CTAS (Create Table As Select) query to identify overdue books and calculate fines.

Description: Write a CTAS query to create a new table that lists each member and the books they have issued but not returned within 30 days. The table should include:
    The number of overdue books.
    The total fines, with each day's fine calculated at $0.50.
    The number of books issued by each member.
    The resulting table should show:
    Member ID
    Number of overdue books
    Total fines
    
  ```sql
    SELECT 
    issued_member_id,
    COUNT(issued_book_name) AS no_of_not_returned_books,
    SUM((overdue_days-30) * 0.5) AS fine
FROM
    (SELECT 
        issued_member_id,
            issued_book_name,
            DATEDIFF(CURRENT_DATE, issued_date) AS overdue_days
    FROM
        return_status a
    RIGHT JOIN issued_status b ON a.issued_id = b.issued_id
    LEFT JOIN books c ON b.issued_book_isbn = c.isbn
    WHERE
        return_date IS NULL) t
GROUP BY issued_member_id order by fine desc;
   ```

## Reports

- **Database Schema**: Detailed table structures and relationships.
- **Data Analysis**: Insights into book categories, employee salaries, member registration trends, and issued books.
- **Summary Reports**: Aggregated data on high-demand books and employee performance.

## Conclusion

This project demonstrates the application of SQL skills in creating and managing a library management system. It includes database setup, data manipulation, and advanced querying, providing a solid foundation for data management and analysis.

