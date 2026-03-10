	#### PROJECT DOCUMENTATION LINE (COPY–PASTE)
    ## You can write this in your report / README:
# Missing passenger values were handled using LEFT JOIN and NULL replacement to ensure
# continuity in trend and route-level analysis.
    
    
    
    
    
    ### data Analysis 
	## Route wise Flight Analysis 
SELECT 
    f.ORIGIN_AIRPORT_ID,
    f.DEST_AIRPORT_ID,
    a1.CITY_NAME AS ORIGIN_CITY,
    a2.CITY_NAME AS DEST_CITY,
    SUM(IFNULL(fm.PASSENGERS, 0)) AS TOTAL_PASSENGERS
FROM Flight f
LEFT JOIN FlightMetrics fm ON f.FLIGHT_ID = fm.FLIGHT_ID                      
JOIN Airport a1 ON f.ORIGIN_AIRPORT_ID = a1.AIRPORT_ID
JOIN Airport a2 ON f.DEST_AIRPORT_ID = a2.AIRPORT_ID
GROUP BY f.ORIGIN_AIRPORT_ID, f.DEST_AIRPORT_ID
ORDER BY TOTAL_PASSENGERS DESC
LIMIT 10;


## Total Passengers Served in the duration.

SELECT 
    f.YEAR,
    f.MONTH,
    ROUND(SUM(IFNULL(fm.PASSENGERS,0))/1000000,2) AS TOTAL_PASSENGERS
FROM Flight f
LEFT JOIN FlightMetrics fm ON f.FLIGHT_ID = fm.FLIGHT_ID
GROUP BY f.YEAR, f.MONTH
ORDER BY f.YEAR, f.MONTH;








