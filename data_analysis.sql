select * from members;
INSERT INTO members(member_id, member_name, member_address, reg_date) 
VALUES
('C101', 'Alice Johnson', '123 Main St', '2021-05-15'),
('C102', 'Bob Smith', '456 Elm St', '2021-06-20'),
('C103', 'Carol Davis', '789 Oak St', '2021-07-10'),
('C104', 'Dave Wilson', '567 Pine St', '2021-08-05'),
('C105', 'Eve Brown', '890 Maple St', '2021-09-25'),
('C106', 'Frank Thomas', '234 Cedar St', '2021-10-15'),
('C107', 'Grace Taylor', '345 Walnut St', '2021-11-20'),
('C108', 'Henry Anderson', '456 Birch St', '2021-12-10'),
('C109', 'Ivy Martinez', '567 Oak St', '2022-01-05'),
('C110', 'Jack Wilson', '678 Pine St', '2022-02-25'),
('C118', 'Sam', '133 Pine St', '2024-06-01'),    
('C119', 'John', '143 Main St', '2024-05-01');
SELECT * FROM members;


-- Insert values into each branch table
INSERT INTO branch(branch_id, manager_id, branch_address, contact_no) 
VALUES
('B001', 'E109', '123 Main St', '+919099988676'),
('B002', 'E109', '456 Elm St', '+919099988677'),
('B003', 'E109', '789 Oak St', '+919099988678'),
('B004', 'E110', '567 Pine St', '+919099988679'),
('B005', 'E110', '890 Maple St', '+919099988680');

alter table branch
modify contact_no varchar(20);
SELECT * FROM branch;


-- Insert values into each employees table
INSERT INTO employee(emp_id, emp_name, position, salary, branch_id) 
VALUES
('E101', 'John Doe', 'Clerk', 60000.00, 'B001'),
('E102', 'Jane Smith', 'Clerk', 45000.00, 'B002'),
('E103', 'Mike Johnson', 'Librarian', 55000.00, 'B001'),
('E104', 'Emily Davis', 'Assistant', 40000.00, 'B001'),
('E105', 'Sarah Brown', 'Assistant', 42000.00, 'B001'),
('E106', 'Michelle Ramirez', 'Assistant', 43000.00, 'B001'),
('E107', 'Michael Thompson', 'Clerk', 62000.00, 'B005'),
('E108', 'Jessica Taylor', 'Clerk', 46000.00, 'B004'),
('E109', 'Daniel Anderson', 'Manager', 57000.00, 'B003'),
('E110', 'Laura Martinez', 'Manager', 41000.00, 'B005'),
('E111', 'Christopher Lee', 'Assistant', 65000.00, 'B005');
SELECT * FROM employee;


-- Inserting into books table 
INSERT INTO books(isbn, book_title, category, rental_price, status, author, publisher) 
VALUES
('978-0-553-29698-2', 'The Catcher in the Rye', 'Classic', 7.00, 'yes', 'J.D. Salinger', 'Little, Brown and Company'),
('978-0-330-25864-8', 'Animal Farm', 'Classic', 5.50, 'yes', 'George Orwell', 'Penguin Books'),
('978-0-14-118776-1', 'One Hundred Years of Solitude', 'Literary Fiction', 6.50, 'yes', 'Gabriel Garcia Marquez', 'Penguin Books'),
('978-0-525-47535-5', 'The Great Gatsby', 'Classic', 8.00, 'yes', 'F. Scott Fitzgerald', 'Scribner'),
('978-0-141-44171-6', 'Jane Eyre', 'Classic', 4.00, 'yes', 'Charlotte Bronte', 'Penguin Classics'),
('978-0-307-37840-1', 'The Alchemist', 'Fiction', 2.50, 'yes', 'Paulo Coelho', 'HarperOne'),
('978-0-679-76489-8', 'Harry Potter and the Sorcerers Stone', 'Fantasy', 7.00, 'yes', 'J.K. Rowling', 'Scholastic'),
('978-0-7432-4722-4', 'The Da Vinci Code', 'Mystery', 8.00, 'yes', 'Dan Brown', 'Doubleday'),
('978-0-09-957807-9', 'A Game of Thrones', 'Fantasy', 7.50, 'yes', 'George R.R. Martin', 'Bantam'),
('978-0-393-05081-8', 'A Peoples History of the United States', 'History', 9.00, 'yes', 'Howard Zinn', 'Harper Perennial'),
('978-0-19-280551-1', 'The Guns of August', 'History', 7.00, 'yes', 'Barbara W. Tuchman', 'Oxford University Press'),
('978-0-307-58837-1', 'Sapiens: A Brief History of Humankind', 'History', 8.00, 'no', 'Yuval Noah Harari', 'Harper Perennial'),
('978-0-375-41398-8', 'The Diary of a Young Girl', 'History', 6.50, 'no', 'Anne Frank', 'Bantam'),
('978-0-14-044930-3', 'The Histories', 'History', 5.50, 'yes', 'Herodotus', 'Penguin Classics'),
('978-0-393-91257-8', 'Guns, Germs, and Steel: The Fates of Human Societies', 'History', 7.00, 'yes', 'Jared Diamond', 'W. W. Norton & Company'),
('978-0-7432-7357-1', '1491: New Revelations of the Americas Before Columbus', 'History', 6.50, 'no', 'Charles C. Mann', 'Vintage Books'),
('978-0-679-64115-3', '1984', 'Dystopian', 6.50, 'yes', 'George Orwell', 'Penguin Books'),
('978-0-14-143951-8', 'Pride and Prejudice', 'Classic', 5.00, 'yes', 'Jane Austen', 'Penguin Classics'),
('978-0-452-28240-7', 'Brave New World', 'Dystopian', 6.50, 'yes', 'Aldous Huxley', 'Harper Perennial'),
('978-0-670-81302-4', 'The Road', 'Dystopian', 7.00, 'yes', 'Cormac McCarthy', 'Knopf'),
('978-0-385-33312-0', 'The Shining', 'Horror', 6.00, 'yes', 'Stephen King', 'Doubleday'),
('978-0-451-52993-5', 'Fahrenheit 451', 'Dystopian', 5.50, 'yes', 'Ray Bradbury', 'Ballantine Books'),
('978-0-345-39180-3', 'Dune', 'Science Fiction', 8.50, 'yes', 'Frank Herbert', 'Ace'),
('978-0-375-50167-0', 'The Road', 'Dystopian', 7.00, 'yes', 'Cormac McCarthy', 'Vintage'),
('978-0-06-025492-6', 'Where the Wild Things Are', 'Children', 3.50, 'yes', 'Maurice Sendak', 'HarperCollins'),
('978-0-06-112241-5', 'The Kite Runner', 'Fiction', 5.50, 'yes', 'Khaled Hosseini', 'Riverhead Books'),
('978-0-06-440055-8', 'Charlotte''s Web', 'Children', 4.00, 'yes', 'E.B. White', 'Harper & Row'),
('978-0-679-77644-3', 'Beloved', 'Fiction', 6.50, 'yes', 'Toni Morrison', 'Knopf'),
('978-0-14-027526-3', 'A Tale of Two Cities', 'Classic', 4.50, 'yes', 'Charles Dickens', 'Penguin Books'),
('978-0-7434-7679-3', 'The Stand', 'Horror', 7.00, 'yes', 'Stephen King', 'Doubleday'),
('978-0-451-52994-2', 'Moby Dick', 'Classic', 6.50, 'yes', 'Herman Melville', 'Penguin Books'),
('978-0-06-112008-4', 'To Kill a Mockingbird', 'Classic', 5.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.'),
('978-0-553-57340-1', '1984', 'Dystopian', 6.50, 'yes', 'George Orwell', 'Penguin Books'),
('978-0-7432-4722-5', 'Angels & Demons', 'Mystery', 7.50, 'yes', 'Dan Brown', 'Doubleday'),
('978-0-7432-7356-4', 'The Hobbit', 'Fantasy', 7.00, 'yes', 'J.R.R. Tolkien', 'Houghton Mifflin Harcourt');
alter table books
modify publisher varchar(50);
alter table books
modify category varchar(100);
alter table books
modify author varchar(50);
select * from books;


-- inserting into issued table
INSERT INTO issued_status(issued_id, issued_member_id, issued_book_name, issued_date, issued_book_isbn, issued_emp_id) 
VALUES
('IS106', 'C106', 'Animal Farm', '2024-03-10', '978-0-330-25864-8', 'E104'),
('IS107', 'C107', 'One Hundred Years of Solitude', '2024-03-11', '978-0-14-118776-1', 'E104'),
('IS108', 'C108', 'The Great Gatsby', '2024-03-12', '978-0-525-47535-5', 'E104'),
('IS109', 'C109', 'Jane Eyre', '2024-03-13', '978-0-141-44171-6', 'E105'),
('IS110', 'C110', 'The Alchemist', '2024-03-14', '978-0-307-37840-1', 'E105'),
('IS111', 'C109', 'Harry Potter and the Sorcerers Stone', '2024-03-15', '978-0-679-76489-8', 'E105'),
('IS112', 'C109', 'A Game of Thrones', '2024-03-16', '978-0-09-957807-9', 'E106'),
('IS113', 'C109', 'A Peoples History of the United States', '2024-03-17', '978-0-393-05081-8', 'E106'),
('IS114', 'C109', 'The Guns of August', '2024-03-18', '978-0-19-280551-1', 'E106'),
('IS115', 'C109', 'The Histories', '2024-03-19', '978-0-14-044930-3', 'E107'),
('IS116', 'C110', 'Guns, Germs, and Steel: The Fates of Human Societies', '2024-03-20', '978-0-393-91257-8', 'E107'),
('IS117', 'C110', '1984', '2024-03-21', '978-0-679-64115-3', 'E107'),
('IS118', 'C101', 'Pride and Prejudice', '2024-03-22', '978-0-14-143951-8', 'E108'),
('IS119', 'C110', 'Brave New World', '2024-03-23', '978-0-452-28240-7', 'E108'),
('IS120', 'C110', 'The Road', '2024-03-24', '978-0-670-81302-4', 'E108'),
('IS121', 'C102', 'The Shining', '2024-03-25', '978-0-385-33312-0', 'E109'),
('IS122', 'C102', 'Fahrenheit 451', '2024-03-26', '978-0-451-52993-5', 'E109'),
('IS123', 'C103', 'Dune', '2024-03-27', '978-0-345-39180-3', 'E109'),
('IS124', 'C104', 'Where the Wild Things Are', '2024-03-28', '978-0-06-025492-6', 'E110'),
('IS125', 'C105', 'The Kite Runner', '2024-03-29', '978-0-06-112241-5', 'E110'),
('IS126', 'C105', 'Charlotte''s Web', '2024-03-30', '978-0-06-440055-8', 'E110'),
('IS127', 'C105', 'Beloved', '2024-03-31', '978-0-679-77644-3', 'E110'),
('IS128', 'C105', 'A Tale of Two Cities', '2024-04-01', '978-0-14-027526-3', 'E110'),
('IS129', 'C105', 'The Stand', '2024-04-02', '978-0-7434-7679-3', 'E110'),
('IS130', 'C106', 'Moby Dick', '2024-04-03', '978-0-451-52994-2', 'E101'),
('IS131', 'C106', 'To Kill a Mockingbird', '2024-04-04', '978-0-06-112008-4', 'E101'),
('IS132', 'C106', 'The Hobbit', '2024-04-05', '978-0-7432-7356-4', 'E106'),
('IS133', 'C107', 'Angels & Demons', '2024-04-06', '978-0-7432-4722-5', 'E106'),
('IS134', 'C107', 'The Diary of a Young Girl', '2024-04-07', '978-0-375-41398-8', 'E106'),
('IS135', 'C107', 'Sapiens: A Brief History of Humankind', '2024-04-08', '978-0-307-58837-1', 'E108'),
('IS136', 'C107', '1491: New Revelations of the Americas Before Columbus', '2024-04-09', '978-0-7432-7357-1', 'E102'),
('IS137', 'C107', 'The Catcher in the Rye', '2024-04-10', '978-0-553-29698-2', 'E103'),
('IS138', 'C108', 'The Great Gatsby', '2024-04-11', '978-0-525-47535-5', 'E104'),
('IS139', 'C109', 'Harry Potter and the Sorcerers Stone', '2024-04-12', '978-0-679-76489-8', 'E105'),
('IS140', 'C110', 'Animal Farm', '2024-04-13', '978-0-330-25864-8', 'E102');
select * from issued_status;


-- inserting into return table
INSERT INTO return_status(return_id, issued_id, return_date) 
VALUES
('RS104', 'IS106', '2024-05-01'),
('RS105', 'IS107', '2024-05-03'),
('RS106', 'IS108', '2024-05-05'),
('RS107', 'IS109', '2024-05-07'),
('RS108', 'IS110', '2024-05-09'),
('RS109', 'IS111', '2024-05-11'),
('RS110', 'IS112', '2024-05-13'),
('RS111', 'IS113', '2024-05-15'),
('RS112', 'IS114', '2024-05-17'),
('RS113', 'IS115', '2024-05-19'),
('RS114', 'IS116', '2024-05-21'),
('RS115', 'IS117', '2024-05-23'),
('RS116', 'IS118', '2024-05-25'),
('RS117', 'IS119', '2024-05-27'),
('RS118', 'IS120', '2024-05-29');
SELECT * FROM issued_status;

-- Task 1. Create a New Book Record -- "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"

insert into books (isbn, book_title, category, rental_price, status, author, publisher)
values("978-1-60129-456-2", 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');

-- Task 2: Update an Existing Member's Address whose member_id is "C103";

select * from members;
update members
set member_address="790 Oak Street"
where member_id = "C103";

-- Task 3: Delete the record with issued_id = 'IS121' from the issued_status table.

select * from issued_status;
delete from issued_status 
where issued_id="IS121";

-- Task 4: Retrieve All Books Issued by a Specific Employee -- Objective: Select all books issued by the employee with emp_id = 'E101'.

select * from issued_status;
select issued_book_name from issued_status where issued_emp_id="E101";

-- Task 5: List Members Who Have Issued More Than One Book -- Objective: Use GROUP BY to find members who have issued more than one book.
select issued_member_id, m.member_name,issued_more_books from (
select issued_member_id,count(*) as issued_more_books from issued_status group by issued_member_id having issued_more_books>1)t join members m 
on t.issued_member_id=m.member_id order by 3;

-- Task 6: Create Summary Tables: Used CTAS to generate new tables based on query results - each book and total book_issued_cnt**
select * from issued_status;

create table issued_books as
select issued_book_name, count(*) as no_of_issued  from issued_status group by issued_book_name;
select * from issued_books;

-- Data analysis

-- Task 7. Retrieve All Books in a Specific Category:
select * from books;
select book_title, category from books where category="Classic";

-- Task 8: Find Total Rental Income by Category:

select * from books;
select category, sum(rental_price) as total_rental_price from books group by category order by 2 desc;

-- Task 9: List Members Who Registered in the Last 180 Days

select * from members;
select * from members where reg_date >= '2024-05-01'-'interval 180 day';

-- task 10:  List Employees with Their Branch Manager's Name and their branch details:
select a.branch_id, branch_address, a.emp_id, a.emp_name, a.position, a.salary, b.manager_id, c.emp_name from employee a join branch b 
on a.branch_id=b.branch_id join employee c on b.manager_id=c.emp_id;

select * from branch;

-- Task 11.Create a Table of Books with Rental Price Above a Certain Threshold
alter table books
modify rental_price float;

create table high_priced_books as
select * from books where rental_price>7.00; 

-- Task 12: Retrieve the List of Books Not Yet Returned

select a.issued_id, issued_book_name, b.return_date from issued_status a left join return_status b
on a.issued_id=b.issued_id where b.return_date is null;

-- advanced sql operations
-- Task 13: Identify Members with Overdue Books
-- Write a query to identify members who have overdue books (assume a 30-day return period).
-- Display the member's_id, member's name, book title, issue date, and days overdue.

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
    
-- Task 14: Update Book Status on Return
-- Write a query to update the status of books in the books table to "Yes" when they are returned (based on entries in the return_status table).

-- creating store procedure for this question
select * from books;
select * from issued_status;
select * from return_status;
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

-- Branch Performance Report
-- Task:15 Create a query that generates a performance report for each branch, 
-- showing the number of books issued, the number of books returned, and the total revenue generated from book rentals.

-- select * from employee; emp_id,branch_id;
-- select * from branch; branch id, manager_id;
-- select * from members; member_id
-- select * from books; isbn,
-- select * from issued_status; issued_id, issued_emp_id, issued_book_isbn
-- select * from return_status; return_id, issued_id,return_book_isbn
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

-- Task 16: CTAS: Create a Table of Active Members
-- Use the CREATE TABLE AS (CTAS) statement to create a new table
-- active_members containing members who have issued at least one book in the last 2 months.

-- since the data is of 2024 , and it's 2026 i will use the max-month as the latest month

create table latest_active_members as 
with active_members as (
select issued_id, issued_member_id,member_name, issued_date, datediff('2024-06-01',issued_date) as latest_days
from issued_status a join members b 
on a.issued_member_id=b.member_id
)
select active_members.issued_member_id, active_members.member_name, count(active_members.issued_id) as no_of_issued_books 
 from active_members where active_members.latest_days<60  group by  active_members.issued_member_id,active_members.member_name;
 
-- Task 17: Find Employees with the Most Book Issues Processed
-- Write a query to find the top 3 employees who have processed the most book issues. 
-- Display the employee name, number of books processed, and their branch.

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

-- Task 19: Stored Procedure Objective: Create a stored procedure to manage the status of books in a library system. Description: 
-- Write a stored procedure that updates the status of a book in the library based on its issuance. The procedure should function as follows: 
-- The stored procedure should take the book_id as an input parameter. The procedure should first check if the book is available (status = 'yes').
-- If the book is available, it should be issued, and the status in the books table should be updated to 'no'. If the book is not available
-- (status = 'no'),the procedure should return an error message indicating that the book is currently not available.
select * from issued_status; 
select * from books;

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


-- Task 19: Create Table As Select (CTAS) Objective: Create a CTAS (Create Table As Select) query to identify overdue books and calculate fines.
-- Description: Write a CTAS query to create a new table that lists each member and the books they have issued but
-- not returned within 30 days. The table should include: The number of overdue books. The total fines, with each day's fine calculated at $0.50. 
-- The number of books issued by each member. The resulting table should show: Member ID Number of overdue books Total fines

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





