-- MOST WANTED
-- Tinsel Tinkertoe runs the Toy Workshop and is already sweating. "Which toys do I start on first? Tell me what everyone wants."
-- Each row of wishes is one toy on one child's list (rank 1 is their top wish).

select 
  name as toy
  , count(distinct child_id) as wishes
from wishes w
left join toys t
  on w.toy_id = t.id
group by name
order by wishes desc, name
limit 3;
