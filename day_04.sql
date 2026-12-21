-- WORKSHOP HOURS
-- "Fine, but how long will it all take?" Tinsel asks. Every toy has a build_minutes, and every wish is one toy to build.
select 
    t.category
  , sum(t.build_minutes) / 60.0 as hours
from toys t
right join wishes w 
  on t.id = w.toy_id
group by category
order by hours desc;
