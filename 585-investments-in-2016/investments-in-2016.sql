SELECT ROUND(SUM(s.summ), 2) AS tiv_2016
FROM

(select (sum(t.tiv_2016)) as summ

from Insurance t

where (t.lat,t.lon) in (

    select lat,lon from Insurance

    group by lat , lon 

    having count(*) = 1 
)

and  (t.tiv_2015) in (

    select tiv_2015 

    from Insurance 

    group by tiv_2015
    having   count(tiv_2015) > 1  
)) s
