-- REPORT FOR DUTY
-- Snow squeaks under your boots as you reach the workshop gate. You're the North Pole's first ever data elf: until this year, the elves kept everything in their heads and on very long scrolls. Pepper Mintwhistle, Head Elf, hands you a mug of cocoa and a login.
-- "Start gently," she says. "The Wrapping team asked who's on their rota this year. Can you pull that up?"

select 
  name
from elves e
where department = 'Wrapping'
order by name asc
;
