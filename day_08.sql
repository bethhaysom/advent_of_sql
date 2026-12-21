-- WHOSE BADGE?
-- Every entry records who made it: recorded_by is the id of the elf whose badge was used to log in.
select 
  name as elf
  , count(n.id) as entries
from night_entries n
left join elves e
  on e.id = n.recorded_by
group by name
order by entries desc, name ;
