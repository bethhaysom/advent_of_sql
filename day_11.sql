-- GROUNDED
-- "Fine," Dusty sighs. "One of the team hurt a hoof in practice. We've kept it quiet. Nobody wants a panic in December."

with recent_flights_ as (
  select 
    f.reindeer_id
    , sum(case when date(flown_on) >= '2026-11-26' then 1 else 0 end) as recent_
  from flights f
  group by f.reindeer_id
  having recent_ = 0
)

select 
  name as reindeer
  , max(date(flown_on)) as last_flight
from recent_flights_ r
left join flights f
  on r.reindeer_id = f.reindeer_id
left join reindeer r2
  on r.reindeer_id = r2.id
group by name
order by name;
