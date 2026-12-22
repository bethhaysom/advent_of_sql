-- A HEAVY SLEIGH
-- Grizzle loads the sleigh. Every nice child gets every toy on their wish list, so the list decides how heavy the sleigh is. Toys have a weight_g in grams.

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
, total_points as (
  select 
    child_id
    , sum( case when version_ = 'false' then 0 else points end ) as true_points
    , sum(points) as recorded_points
  from all_entries
  group by child_id
)
, _weight as (
  select 
    p.child_id
    , case when true_points >=0 then weight_g end as true_weight
    , case when recorded_points >=0 then weight_g end as recorded_weight
  from total_points p
  left join wishes w using (child_id)
    left join toys t 
      on w.toy_id = t.id 
)
  
select 
  'recorded' as version
  , sum(recorded_weight) / 1000.0 as load_kg
from _weight

union 

select 
  'true' as version
  , sum(true_weight) / 1000.0 as load_kg
from _weight
;
