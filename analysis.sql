SELECT channel,COUNT(*) AS events,ROUND(SUM(cents)/100.0,2) AS value_usd
FROM accepted GROUP BY channel ORDER BY events DESC;
