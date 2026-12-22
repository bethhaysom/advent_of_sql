-- RACING THE SUN
-- Santa delivers at midnight, local time, so the route starts where midnight comes first: the biggest utc_offset, then westward. The plan uses the true list.

with edit_nights as (
  select DISTINCT 
    id as id
    , date(logged_at) as dt
    , time(logged_at) as tm
    , 'false' as version_
  from nice_list_log n
  where terminal = 'LOGI-07'
    and time(logged_at) >= '00:00:00'
    and time(logged_at) < '05:00:00'
)
, all_entries as (
  select n.id
    , n.child_id
    , n.points
    , e.version_
  from nice_list_log n
  left join edit_nights e
    on n.id = e.id
)
, true_nice as (
  select 
    child_id
    , sum( case when version_ = 'false' then 0 else points end ) as true_points
  from all_entries
  group by child_id
  having true_points >= 0
)
, true_weight as (
  select 
    p.child_id
    , weight_g as true_weight
  from true_nice p
  left join wishes w using (child_id)
    left join toys t 
      on w.toy_id = t.id 
)

select 
  utc_offset
  , count(distinct child_id) as children
  , sum(true_weight) / 1000.0 as load_kg
from true_weight w 
left join children c
  on w.child_id = c.id 
group by utc_offset
order by utc_offset desc;
