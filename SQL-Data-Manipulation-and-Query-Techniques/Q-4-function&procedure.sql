-- Functions

-- Create function to calculate average price of books
create function book_avg()
returns int
language sql
as
$$
   select avg(price) from books
$$

select book_avg()

-- Function to delete a book by id
create function delete_book(bookId int)
returns void
language sql
as 
$$
   delete from books where id=bookId  
$$

select delete_book(12)

-- Procedures

-- Create procedure to delete a book by id

create procedure delete_by_procedure(bookId int)
language plpgsql
as 
$$
    begin
     delete from books where id=bookId;
    end;
$$

call delete_by_procedure(15)

-- Create procedure that Update stock based on category and stock conditions.

create procedure update_stock_with_conditions(b_category varchar,b_stock int) 
language plpgsql
as 
$$
    declare
       total_book int;
    begin
     select count(stock) into total_book from books
     where category = b_category and total_book < b_stock;

     update books set stock = stock+100
     where category = b_category and total_book < b_stock;
    end;
$$



call update_stock_with_conditions('Web',15)




