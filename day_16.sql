-- WHO WAS THERE?
-- Bram Lanternlight runs Security, and every door at the North Pole has a badge reader. door_swipes records each swipe: the elf, the time, the door, and the direction ('in' or 'out').

with filt_elves as (
  select *
  from door_swipes 
  where time(swiped_at) >= '00:00:00' 
    and time(swiped_at) < '05:00:00' 
    and direction = 'in'
    and door = 'Logistics Bay'
)

select 
  e.name as elf
  , count(distinct date(swiped_at)) as nights
from filt_elves f
join elves e 
  on f.elf_id = e.id 
group by e.name
order by nights desc, elf;
