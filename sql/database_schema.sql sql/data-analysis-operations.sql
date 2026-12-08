USE wearable_health_analytics;

SELECT COUNT(*) AS total_participants
FROM participants;
SELECT COUNT(*) AS total_executions
FROM executions;
SELECT COUNT(*) AS total_sensor_readings
FROM sensor_readings;
SELECT
    device_type,
    COUNT(*) AS total_readings
FROM sensor_readings
GROUP BY device_type;
USE wearable_health_analytics;
SELECT
    COUNT(*) AS smartwatch_readings,
    COUNT(DISTINCT execution_id) AS smartwatch_executions,
    MIN(timestamp) AS first_timestamp,
    MAX(timestamp) AS last_timestamp
FROM sensor_readings
WHERE device_type = 'Smartwatch';
SELECT DISTINCT execution_id
FROM sensor_readings
WHERE device_type = 'Smartwatch';
DELETE FROM sensor_readings
WHERE device_type = 'Smartwatch'
AND execution_id = 's01_01';
SELECT device_type, COUNT(*) AS total_readings
FROM sensor_readings
GROUP BY device_type;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';
SELECT
    device_type,
    COUNT(*) AS total_readings
FROM sensor_readings
GROUP BY device_type;

DESCRIBE sensor_readings;

USE wearable_health_analytics;

SELECT
    (SELECT COUNT(*) FROM participants) AS total_participants,
    (SELECT COUNT(*) FROM executions) AS total_executions,
    (SELECT COUNT(*) FROM sensor_readings) AS current_sensor_readings;

SELECT
    device_type,
    COUNT(*) AS total_readings
FROM sensor_readings
GROUP BY device_type;


USE wearable_health_analytics;

SELECT
    activity_label,
    COUNT(*) AS total_readings
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY activity_label
ORDER BY total_readings DESC;


SELECT
    execution_id,
    activity_label,
    COUNT(*) AS total_readings
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY execution_id, activity_label
ORDER BY execution_id, activity_label;


USE wearable_health_analytics;

SELECT
    COUNT(*) AS total_readings,
    SUM(x_acc IS NULL) AS missing_x_acc,
    SUM(y_acc IS NULL) AS missing_y_acc,
    SUM(z_acc IS NULL) AS missing_z_acc,
    SUM(x_gyro IS NULL) AS missing_x_gyro,
    SUM(y_gyro IS NULL) AS missing_y_gyro,
    SUM(z_gyro IS NULL) AS missing_z_gyro,
    SUM(timestamp IS NULL) AS missing_timestamps,
    SUM(activity_label IS NULL) AS missing_activity_labels
FROM sensor_readings
WHERE device_type = 'Smartphone';


USE wearable_health_analytics;

SELECT
    activity_label,
    COUNT(*) AS total_readings,
    ROUND(AVG(x_acc), 4) AS avg_x_acc,
    ROUND(AVG(y_acc), 4) AS avg_y_acc,
    ROUND(AVG(z_acc), 4) AS avg_z_acc,
    ROUND(AVG(x_gyro), 4) AS avg_x_gyro,
    ROUND(AVG(y_gyro), 4) AS avg_y_gyro,
    ROUND(AVG(z_gyro), 4) AS avg_z_gyro
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY activity_label
ORDER BY activity_label;


USE wearable_health_analytics;

SELECT
    activity_label,
    COUNT(*) AS total_readings,
    ROUND(STDDEV_POP(x_acc), 4) AS sd_x_acc,
    ROUND(STDDEV_POP(y_acc), 4) AS sd_y_acc,
    ROUND(STDDEV_POP(z_acc), 4) AS sd_z_acc
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY activity_label
ORDER BY activity_label;


USE wearable_health_analytics;

SELECT
    LEFT(execution_id, 3) AS participant_id,
    COUNT(*) AS total_readings,
    COUNT(DISTINCT execution_id) AS total_executions,
    COUNT(DISTINCT activity_label) AS activities_recorded
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY LEFT(execution_id, 3)
ORDER BY participant_id;


SELECT
    LEFT(execution_id, 3) AS participant_id,
    COUNT(*) AS total_readings
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY LEFT(execution_id, 3)
ORDER BY total_readings DESC;


SELECT
    LEFT(execution_id, 3) AS participant_id,
    activity_label,
    COUNT(*) AS total_readings
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY LEFT(execution_id, 3), activity_label
ORDER BY participant_id, activity_label;


SELECT
    activity_label,
    COUNT(*) AS total_readings,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM sensor_readings
         WHERE device_type = 'Smartphone'),
        2
    ) AS percentage
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY activity_label
ORDER BY percentage DESC;


SELECT
    activity_label,
    COUNT(*) AS total_readings,
    ROUND(AVG(x_acc), 4) AS avg_x_acc,
    ROUND(AVG(y_acc), 4) AS avg_y_acc,
    ROUND(AVG(z_acc), 4) AS avg_z_acc
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY activity_label
ORDER BY activity_label;


SELECT
    activity_label,
    ROUND(STDDEV_POP(x_acc), 4) AS sd_x_acc,
    ROUND(STDDEV_POP(y_acc), 4) AS sd_y_acc,
    ROUND(STDDEV_POP(z_acc), 4) AS sd_z_acc
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY activity_label
ORDER BY activity_label;


SELECT
    execution_id,
    activity_label,
    COUNT(*) AS total_readings,
    MIN(timestamp) AS start_timestamp,
    MAX(timestamp) AS end_timestamp,
    ROUND(
        (MAX(timestamp) - MIN(timestamp)) / 1000,
        2
    ) AS duration_seconds
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY execution_id, activity_label
ORDER BY execution_id, activity_label;


SELECT
    activity_label,
    COUNT(*) AS total_executions,
    ROUND(AVG(duration_seconds), 2) AS avg_duration_seconds,
    ROUND(MIN(duration_seconds), 2) AS min_duration_seconds,
    ROUND(MAX(duration_seconds), 2) AS max_duration_seconds
FROM (
    SELECT
        execution_id,
        activity_label,
        (MAX(timestamp) - MIN(timestamp)) / 1000
            AS duration_seconds
    FROM sensor_readings
    WHERE device_type = 'Smartphone'
    GROUP BY execution_id, activity_label
) AS activity_durations
GROUP BY activity_label
ORDER BY avg_duration_seconds DESC;


SELECT
    LEFT(execution_id, 3) AS participant_id,
    activity_label,
    COUNT(*) AS total_executions,
    ROUND(AVG(duration_seconds), 2) AS avg_duration_seconds
FROM (
    SELECT
        execution_id,
        activity_label,
        (MAX(timestamp) - MIN(timestamp)) / 1000
            AS duration_seconds
    FROM sensor_readings
    WHERE device_type = 'Smartphone'
    GROUP BY execution_id, activity_label
) AS activity_durations
GROUP BY participant_id, activity_label
ORDER BY participant_id, activity_label;

SELECT
    p.subject_id,
    p.age,
    p.gender,
    p.height_cm,
    p.weight_kg,
    COUNT(e.execution_id) AS total_executions
FROM participants p
LEFT JOIN executions e
    ON p.subject_id = e.subject_id
GROUP BY
    p.subject_id,
    p.age,
    p.gender,
    p.height_cm,
    p.weight_kg
ORDER BY total_executions DESC;

SELECT
    p.subject_id,
    p.age,
    p.gender,
    sr.activity_label,
    COUNT(sr.reading_id) AS total_readings
FROM participants p
INNER JOIN executions e
    ON p.subject_id = e.subject_id
INNER JOIN sensor_readings sr
    ON e.execution_id = sr.execution_id
WHERE sr.device_type = 'Smartphone'
GROUP BY
    p.subject_id,
    p.age,
    p.gender,
    sr.activity_label
ORDER BY
    p.subject_id,
    total_readings DESC;
    
SELECT
    execution_id,
    activity_label,
    MIN(timestamp) AS start_timestamp,
    MAX(timestamp) AS end_timestamp,
    ROUND(
        (MAX(timestamp) - MIN(timestamp)) / 1000,
        2
    ) AS duration_seconds
FROM sensor_readings
WHERE device_type = 'Smartphone'
GROUP BY execution_id, activity_label
ORDER BY duration_seconds DESC;
