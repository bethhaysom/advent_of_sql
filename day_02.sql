-- LETTERS FROM EVERYWHERE
-- The mail room is knee-deep in letters. Every child who wrote to Santa this year has a record in children, and the sleigh team wants to know where they all live before they plan the route.

select
  country
  , count(name) as children
from children c
group by country
order by count(name) desc, country;
