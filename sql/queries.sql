SELECT * FROM engine_sensor_data LIMIT 5;

SELECT AVG("RUL") AS average_rul FROM engine_sensor_data;

SELECT COUNT(DISTINCT engine_id) AS engines_near_failure
FROM engine_sensor_data
WHERE "RUL" < 20;

SELECT
    engine_id,
    MAX(cycle) AS total_lifecycle
FROM engine_sensor_data
GROUP BY engine_id
ORDER BY total_lifecycle DESC
LIMIT 10;

SELECT
    AVG(sensor11) AS avg_sensor11,
    AVG(sensor12) AS avg_sensor12,
    AVG(sensor15) AS avg_sensor15
FROM engine_sensor_data;

SELECT
    engine_id,
    "RUL",
    CASE
        WHEN "RUL" < 20 THEN 'High Risk'
        WHEN "RUL" BETWEEN 20 AND 50 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_category
FROM engine_sensor_data
LIMIT 20;

SELECT
    CASE
        WHEN "RUL" < 20 THEN 'High Risk'
        WHEN "RUL" BETWEEN 20 AND 50 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_category,
    
    COUNT(*) AS engine_count

FROM engine_sensor_data

GROUP BY risk_category;