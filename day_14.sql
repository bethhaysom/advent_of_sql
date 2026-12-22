-- WHICH TERMINAL?
-- Kip Circuitbell from IT pushes their glasses up. "Badges can be borrowed. Terminals can't walk." Each entry records the terminal it was typed on, and terminals says where each one is.

select 
  n.terminal
  , t.location
  , count(n.id) as entries
from nice_list_log n
left join terminals t
  on n.terminal = t.id
where time(logged_at) >= '00:00:00' and time(logged_at) < '05:00:00'
group by n.terminal, t.location
order by entries desc, n.terminal;
