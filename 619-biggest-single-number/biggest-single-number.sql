select max(num) as num 

from


(select num, count(num) as counts

from MyNumbers

group by num) new

where new.counts = 1 
