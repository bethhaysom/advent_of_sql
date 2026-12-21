-- CHECKING IT TWICE
-- The Nice List isn't a list at all: it's a log. Every good or bad deed is an entry in nice_list_log with some points (positive for nice, negative for naughty). A child's score is the sum of their points, and a child is nice when their score is 0 or more.
-- Tansy Candlewick, who runs the Nice List Office, looks pale. "Last year, six children were on the naughty list. Six. Could you count this year's for me?"
with points as (
  select
    n.child_id 
  , sum(points) as points_
  from nice_list_log n
  where date(logged_at) > '2026-01-01'
  group by n.child_id
)
  
select 
  case when points_ < 0 then 'naughty' else 'nice' end as status
  , count(distinct child_id) as children
from points 
group by status
order by status
