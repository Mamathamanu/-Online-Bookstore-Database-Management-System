use mysql1;
show tables;
create table authours(
						authour_id int auto_increment primary key,
                        authour_name varchar(20) not null,
                        birth_year date);
drop table authours;
create table books(
				book_id int auto_increment primary key,
                title varchar(50) not null,
                authour_id int,
                genre varchar(50),
                price decimal(8,2),
                stock int default 0,
                foreign key(authour_id) references authours(authour_id));
create table p_customers(
						customer_id int auto_increment primary key,
                        first_name varchar(30) not null,
                        last_name varchar(30) not null,
                        email varchar(30) unique not null,
                        registration_date date );
                        
create table orders(
					order_id int primary key not null auto_increment,
                    customer_id int ,
                    order_date date ,
                    total_amount decimal(10,2),
                    foreign key(customer_id) references  p_customers(customer_id)); 
                    
select * from authours;
select * from books;
desc authours;
select * from p_customers;
select * from orders;
CREATE TABLE Order_Details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    book_id INT,
    quantity INT CHECK(quantity > 0),
    price DECIMAL(8,2),
    FOREIGN KEY(order_id) REFERENCES Orders(order_id),
    FOREIGN KEY(book_id) REFERENCES Books(book_id)
);
CREATE TABLE Reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    customer_id INT,
    rating DECIMAL(2,1) CHECK(rating >= 0 AND rating <= 5),
    comments VARCHAR(255),
    review_date DATE  ,
    FOREIGN KEY(book_id) REFERENCES Books(book_id),
    FOREIGN KEY(customer_id) REFERENCES p_Customers(customer_id)
);
select * from reviews;
alter table reviews add constraint foreign key(customer_id) references p_customers(customer_id);

#	Modify a column (e.g., increase title length in Books).
alter table books modify column title varchar(150);
desc books;

#Rename a table or column for clarity (e.g., Order_Details → Order_Items).
select * from order_details;
 rename table order_details to Order_items;
 select * from order_items;

 show tables;
 
 #Add comments to tables and columns for documentation.

ALTER TABLE books
MODIFY COLUMN title VARCHAR(150)
COMMENT 'Stores the title of the book';
desc books;
show full columns from books;
SHOW TABLE STATUS LIKE 'books';

-- Authors
INSERT INTO authours (authour_name, birth_year)
VALUES
('J.K. Rowling', '1965-07-31'),
('George Orwell', '1903-06-25'),
('Stephen King', '1947-09-21'),
('Agatha Christie', '1890-09-15'),
('Paulo Coelho', '1947-08-24');

-- Books
INSERT INTO Books (title, authour_id, genre, price, stock) VALUES
('Harry Potter 1', 1, 'Fantasy', 499.99, 50),
('Harry Potter 2', 1, 'Fantasy', 549.99, 40),
('Harry Potter 3', 1, 'Fantasy', 599.99, 35),
('1984', 2, 'Dystopian', 399.99, 30),
('Animal Farm', 2, 'Political Satire', 299.99, 25),
('The Shining', 3, 'Horror', 450.00, 20),
('IT', 3, 'Horror', 650.00, 15),
('Misery', 3, 'Thriller', 400.00, 18),
('Murder on the Orient Express', 4, 'Mystery', 350.00, 22),
('Death on the Nile', 4, 'Mystery', 375.00, 20),
('And Then There Were None', 4, 'Mystery', 420.00, 16),
('The Alchemist', 5, 'Fiction', 299.00, 45),
('Brida', 5, 'Fiction', 280.00, 25),
('Eleven Minutes', 5, 'Fiction', 320.00, 30),
('Fantastic Beasts', 1, 'Fantasy', 480.00, 15),
('Homage to Catalonia', 2, 'History', 390.00, 12),
('Carrie', 3, 'Horror', 350.00, 14),
('The ABC Murders', 4, 'Mystery', 310.00, 18),
('Veronika Decides to Die', 5, 'Fiction', 340.00, 20),
('The Casual Vacancy', 1, 'Drama', 520.00, 10);

-- Customers
INSERT INTO p_Customers (first_name, last_name, email) VALUES
('Rahul', 'Sharma', 'rahul.sharma@gmail.com'),
('Priya', 'Patel', 'priya.patel@gmail.com'),
('Arjun', 'Kumar', 'arjun.kumar@gmail.com'),
('Sneha', 'Reddy', 'sneha.reddy@gmail.com'),
('Vikram', 'Singh', 'vikram.singh@gmail.com'),
('Neha', 'Gupta', 'neha.gupta@gmail.com'),
('Rohit', 'Verma', 'rohit.verma@gmail.com'),
('Anjali', 'Mehta', 'anjali.mehta@gmail.com'),
('Karan', 'Joshi', 'karan.joshi@gmail.com'),
('Pooja', 'Nair', 'pooja.nair@gmail.com');

-- Orders
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-10', 999.98),
(2, '2025-01-12', 450.00),
(3, '2025-01-15', 799.99),
(4, '2025-01-18', 350.00),
(5, '2025-01-20', 650.00),
(6, '2025-01-22', 420.00),
(7, '2025-01-25', 299.00),
(8, '2025-01-27', 1200.00),
(9, '2025-02-01', 480.00),
(10, '2025-02-03', 699.99),
(1, '2025-02-05', 375.00),
(2, '2025-02-08', 840.00),
(3, '2025-02-10', 520.00),
(4, '2025-02-12', 310.00),
(5, '2025-02-15', 940.00);

INSERT INTO Reviews (book_id, customer_id, rating, comments, review_date)
VALUES
(1, 1, 4.5, 'Excellent fantasy book', '2025-03-01'),
(1, 2, 5.0, 'Loved every chapter', '2025-03-02'),
(2, 3, 4.0, 'Very interesting story', '2025-03-03'),
(3, 4, 4.5, 'Amazing sequel', '2025-03-04'),
(4, 5, 5.0, 'A timeless classic', '2025-03-05'),
(4, 6, 4.5, 'Thought-provoking', '2025-03-06'),
(5, 7, 4.0, 'Great political satire', '2025-03-07'),
(6, 8, 4.5, 'Scary and engaging', '2025-03-08'),
(7, 9, 5.0, 'Masterpiece of horror', '2025-03-09'),
(8, 10, 4.0, 'Suspenseful throughout', '2025-03-10'),
(9, 1, 4.5, 'Excellent mystery novel', '2025-03-11'),
(10, 2, 4.0, 'Enjoyable detective story', '2025-03-12'),
(11, 3, 5.0, 'Could not put it down', '2025-03-13'),
(12, 4, 4.5, 'Inspirational read', '2025-03-14'),
(13, 5, 4.0, 'Interesting and unique', '2025-03-15');


ALTER TABLE Reviews
DROP FOREIGN KEY reviews_ibfk_2;

ALTER TABLE Reviews
ADD CONSTRAINT fk_reviews_customer
FOREIGN KEY (customer_id)
REFERENCES p_customers(customer_id);

SHOW CREATE TABLE Reviews;
desc Reviews;
select * from authours;
select * from books;
select * from p_customers;
select * from  orders;
select * from order_items;

INSERT INTO order_items (order_id, book_id, quantity, price)
VALUES
(1, 1, 2, 499.99),
(1, 2, 1, 549.99),
(2, 4, 1, 399.99),
(3, 7, 2, 650.00),
(4, 9, 1, 350.00),
(5, 12, 3, 299.00),
(6, 6, 1, 450.00),
(7, 5, 2, 299.99),
(8, 3, 2, 599.99),
(9, 15, 1, 480.00),

(11, 10, 2, 375.00),
(12, 11, 1, 420.00),
(13, 17, 2, 350.00),
(14, 18, 1, 310.00),
(15, 19, 2, 340.00);
#List all books by a particular author
select B.book_id,
		B.title,
        A.authour_id,
        A.authour_name
	from books b
    join authours A on A.authour_id=B.authour_id
where A.authour_name='J.K. Rowling';

#	Update book stock after orders are placed.
update books set stock=stock-3
where book_id=1;

#	Delete a book that is out of print.
delete from books where stock=0;
set sql_safe_updates=0;
delete from books where book_id=20;

#Show all orders of a customer with total amounts.
select c.customer_id,
		concat(c.first_name," ",c.last_name) as full_name,
        o.order_id,
        o.total_amount
	from p_customers c 
    join orders o on c.customer_id=o.customer_id
    where c.customer_id=1;
    
    
#	Find books with price > 500.
select * from books;
select * from books 
	where price>500;
    
#Show books along with average ratings using JOINs and aggregate functions.
select  * from books;
select * from reviews;
select b.book_id,
		b.title,
       avg(r.rating) as avg_rating
        from books b 
        join reviews r on b.book_id=r.book_id
        group by b.book_id,b.title
        order by avg_rating desc;
        
#Use CASE WHEN to categorize books as “Cheap”, “Moderate”, “Expensive”.
select * from books order by price desc;
SELECT *,
CASE
    WHEN price < 300 THEN 'Cheap'
    WHEN price BETWEEN 300 AND 500 THEN 'Moderate'
    ELSE 'Expensive'
END AS price_category
FROM books;

#Handle NULL values for optional comments or genres.
 INSERT INTO reviews (book_id, customer_id, rating, comments, review_date)
VALUES
(1, 3, 4.0, NULL, '2025-04-01'),
(2, 4, 3.5, NULL, '2025-04-02'),
(3, 5, 5.0, NULL, '2025-04-03');

select * from reviews
 where comments is null;   

select ifnull(comments,"replacements")as comments from reviews;
select *,coalesce(comments,"replacements")as comments from reviews;

select * from books;
select * from reviews;

select b.book_id,
		b.title,
        r.comments,
        coalesce(r.comments,"replacements")as Ccomments,
        ifnull(r.comments,"need replacements")as Icomments
	from books b 
    join reviews r on b.book_id=r.book_id;

#Part C: Challenge Tasks
    #1.	Calculate total sales per book.
select b.book_id,
		b.title,
        sum(od.price*od.quantity) as total_sales
        from books b
	join order_items od on
    b.book_id=od.book_id
    group by b.book_id,b.title;

#2.	Find customers who ordered more than 2 books in a single order.
select * from p_customers;
select * from orders;
select * from order_items;

select c.customer_id,
		concat(c.first_name," ",last_name)as full_name,
        o.order_id,
        sum(od.quantity) as ttl_quantity
	from p_customers c 
    join orders o on
    c.customer_id=o.customer_id
    join order_items od on
    o.order_id=od.order_id
group by c.customer_id,full_name,o.order_id
having sum(quantity)>2;

#3.	Truncate Reviews table and verify structure.
truncate table reviews;
desc reviews;
show  full columns from orders;
show create table reviews;

#4.	Drop an old table if no longer needed.
drop table reviews;