-- CHANGED OVERNIGHT
-- Tansy's last full check of the list was on November 16, and it looked normal then. If something went wrong, it went wrong after that.
with nice_pre as (  
  select 
    child_id
  , coalesce(sum(points) filter (where date(logged_at) < '2026-11-17'),0) as score
  from nice_list_log n
  group by child_id
  having score >= 0 
)
 , naughty_now as (
  select 
    p.child_id
    , sum(points) as new_points
  from nice_pre p
  left join nice_list_log l
    on p.child_id = l.child_id
  group by p.child_id
  having sum(points) < 0
 )

select count(distinct child_id) as children
from naughty_now
