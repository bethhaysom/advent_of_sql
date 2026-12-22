-- SEVEN REINDEER
-- Each reindeer can pull max_load_kg. Only reindeer that are still flying can pull anything on Christmas Eve.

select sum(max_load_kg) as capacity_kg
from reindeer 
where id in (
  select distinct reindeer_id
  from flights f
  where flown_on >= '2026-11-26'
);
