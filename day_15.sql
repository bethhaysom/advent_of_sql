-- COOKIE FUEL
-- An investigation runs on cookies. Cocoa Sugarplum in the Kitchen wants to know if the investigators are eating more than usual. Every batch is in cookie_batches; the Kitchen bakes every single day.

SELECT *
FROM cookie_batches
LIMIT 10;

with totals_ as (
  select 
    date(baked_at) as dt
    , sum(cookies) as total_cookies
  from cookie_batches cb
  group by dt
)
, avg_ as (
  select 
    date(dt) as day
    , total_cookies as cookies
    , avg(total_cookies) over (
      order by dt
      rows between 2 preceding and current row
    ) as avg_3d
  from totals_
)

select *
from avg_
where day >= '2026-11-24' and day <= '2026-11-30'
order by day;
