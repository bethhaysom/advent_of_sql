-- CHAIN OF COMMAND
-- Whoever used Holly's badge knew she'd be away. Leave requests go up the chain of management, so you start there. Each elf has a manager_id pointing at their manager.

with chain_ (id, name, department, hired_on, manager_id, level)
as (
  select 
    e.id
    , e.name
    , e.department
    , e.hired_on
    , e.manager_id
    , 0 as level
  from elves as e
  where e.name = 'Holly Frostwhistle' 
  
  union all 

  select 
    e.id
    , e.name
    , e.department
    , e.hired_on
    , e.manager_id
    , c.level + 1 as level
  from elves as e
  inner join chain_ as c
    on e.id = c.manager_id
  
)

select 
    e.name
    , max(e.level) as level
from chain_ as e
group by e.name
having level > 0
order by level asc 
;
