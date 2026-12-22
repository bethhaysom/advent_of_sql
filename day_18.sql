-- CAUGHT IN THE ACT
-- Being in the building isn't enough. Who was inside the Logistics Bay at the exact moment each fake entry was typed?

with edit_nights as (
  select DISTINCT 
    id as entry_id
    , date(logged_at) as dt
    , time(logged_at) as tm
  from nice_list_log n
  where terminal = 'LOGI-07'
    and time(logged_at) >= '00:00:00'
    and time(logged_at) < '05:00:00'
)
-- select * from edit_nights;
, swipped_ as (
  select *
    , row_number() over (
      partition by d.elf_id
      order by d.swiped_at 
    ) row_
  from door_swipes d
  where door = 'Logistics Bay'
)
, swipped_2 as (
  select 
    elf_id
    , case when direction='in' then row_ else row_ - 1 end as row_2
    , min(swiped_at) as in_ 
    , max(swiped_at) as out_
  from swipped_
  group by elf_id, row_2
)
, suspect_ as ( 
  select *
  from edit_nights e
  inner join swipped_2 s
    on e.dt = date(s.in_) and e.tm > time(in_) and e.tm < time(out_)
  left join elves el
    on el.id = s.elf_id
)
-- select * from suspect_;
select 
    name as elf
  , count(entry_id) as entries
from suspect_
group by name;
