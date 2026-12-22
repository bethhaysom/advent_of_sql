-- EVERY SINGLE TIME
-- A suspect has to have been there on every night the list was tampered with. Not most nights. Every one.

with edit_nights as (
  select DISTINCT date(logged_at) as dt
  from nice_list_log n
  where terminal = 'LOGI-07'
    and time(logged_at) >= '00:00:00'
    and time(logged_at) < '05:00:00'
)

, swipped_ as (
  select *
  from door_swipes d
  where time(swiped_at) >= '00:00:00'
    and time(swiped_at) < '05:00:00'
    and door = 'Logistics Bay'
    and direction = 'in'
)

select el.name as elf
from edit_nights e
inner join swipped_ s
  on date(s.swiped_at) = e.dt
left join elves el
  on el.id = s.elf_id
group by el.name 
having count(distinct e.dt) = (select count(distinct dt) from edit_nights)
order by el.name
;
