SELECT 
    CONCAT(d.forename, ' ', d.surname) AS piloto,
    d.nationality AS nacionalidad,
    COUNT(d.driverId) AS total_victorias
FROM results r
INNER JOIN drivers d ON r.driverId = d.driverId
WHERE r.position = 1
AND COUNT(d.driverId) >= (SELECT
										d.driverId
									    COUNT(r.driverId) AS total_victorias
									FROM results r
									JOIN drivers d ON r.driverId = d.driverId
									WHERE r.position = 1
									AND COUNT(d.driverId)
									GROUP BY r.driverId
									ORDER BY total_victorias DESC
									LIMIT 10;
								)
GROUP BY r.driverId
ORDER BY total_victorias DESC
LIMIT 11;


SELECT
	d.driverId
   COUNT(r.driverId) AS total_victorias
FROM results r
JOIN drivers d ON r.driverId = d.driverId
WHERE r.position = 1
GROUP BY r.driverId
ORDER BY total_victorias DESC
LIMIT 10;