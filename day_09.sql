-- WISH YOU WERE HERE
-- "They were at the Gingerbread Spa," Tansy says. "Booked months ago." Time off is recorded in elf_leave: one row per stretch of leave, with from_date and to_date (both days included).

with on_leave_logs as (
  select *
  from elf_leave e
  left join nice_list_log n
    on e.elf_id = n.recorded_by and e.from_date < date(n.logged_at) and e.to_date > date(n.logged_at)
)
, total_hol_logs as (
  select 
    elf_id as elf
    , count(id) as entries
  from on_leave_logs
  group by elf_id
  having count(id) > 0
)

select 
  name as elf
  , entries
from total_hol_logs l
left join elves e
  on l.elf = e.id;
