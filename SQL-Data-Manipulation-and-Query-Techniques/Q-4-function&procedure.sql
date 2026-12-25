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
