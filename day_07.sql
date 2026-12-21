-- THE NIGHT SHIFT
-- The Nice List Office is open 8:00 to 19:00. Nobody should be writing to the list in the middle of the night. All times in the data are North Pole time.
select
  date(logged_at) as night
  , count(id) as entries
from nice_list_log 
where time(logged_at) >= '00:00:00' and time(logged_at) < '05:00:00'
group by date(logged_at);
