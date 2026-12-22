-- QUALITY CONTROL
-- Back in the workshop, Bramble Gumdrop is fuming over a pile of wobbly rocking horses. Every finished toy is in builds, and passed_qc says whether it passed quality control.

select 
  e.name as elf
  , count(b.id) as builds
  , count(b.id) - sum(b.passed_qc) as failed
from builds b
left join elves e
  on b.elf_id = e.id
group by e.name
having count(b.id) >= 20
order by (count(b.id) - sum(passed_qc)) * 100.0 / count(b.id) desc, e.name
limit 3;
