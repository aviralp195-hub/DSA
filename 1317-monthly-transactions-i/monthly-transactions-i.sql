select  DATE_FORMAT(trans_date, '%Y-%m') AS month,
    country,
    COUNT(*) AS trans_count,
    SUM(amount) AS trans_total_amount,

SUM( case state when 'approved' then 1 else 0 END ) as approved_count , SUM( case state WHEN 'approved' then amount else 0  END  ) as approved_total_amount


from Transactions

group by month , country 