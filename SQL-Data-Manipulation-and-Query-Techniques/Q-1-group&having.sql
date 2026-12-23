select * from books

-- Find is null / not null
select * from books where isbn is null   

select * from books where isbn is not null 


-- COALESCE
select *, coalesce(isbn,0) as isbn, coalesce(pages,0) as pages from books;

-- LIMIT
select * from books limit 5

-- OFFSET
select * from books offset 5

-- Pagination  -> [5,5,5]  
select * from books limit 5 offset 5 * 0 -- 1-1 = 0
select * from books limit 5 offset 5 * 1 -- 2-1 = 1
select * from books limit 5 offset 5 * 2 -- 3-1 = 2

-- Group By   -> math-1 -> 5 , 100 = 5*100 = 500 , math - 2 -> 2 , 200 = 400  => 900
select category from books group by category

select category, sum(price * stock) as "Total" from books group by category