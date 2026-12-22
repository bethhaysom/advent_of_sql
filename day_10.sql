-- REINDEER GAMES
-- You need some air. Dusty Hayloft, who runs Reindeer Care, invites you to the stables to see the training log. Every practice flight is in flights, with its km.

select 
  name as reindeer
  , sum(km) as km
from flights k
left join reindeer r
on r.id = k.reindeer_id
where flown_on >= '2026-11-01' and flown_on < '2026-12-01'
group by name
order by km desc, name;
