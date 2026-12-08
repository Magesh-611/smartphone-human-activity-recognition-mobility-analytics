CREATE DATABASE wearable_health_analytics;
USE wearable_health_analytics;
CREATE TABLE participants (
    subject_id VARCHAR(5) PRIMARY KEY,
    age INT,
    gender CHAR(1),
    height_cm INT,
    weight_kg INT,
    dominant_hand CHAR(1),
    total_executions INT
);
CREATE TABLE executions (
    execution_id VARCHAR(10) PRIMARY KEY,
    subject_id VARCHAR(5) NOT NULL,
    orientation VARCHAR(20),
    first_turn CHAR(1),
    second_turn CHAR(1),
    FOREIGN KEY (subject_id)
        REFERENCES participants(subject_id)
);
CREATE TABLE sensor_readings (
    reading_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    execution_id VARCHAR(10) NOT NULL,
    device_type VARCHAR(15) NOT NULL,
    x_acc DOUBLE,
    y_acc DOUBLE,
    z_acc DOUBLE,
    x_gyro DOUBLE,
    y_gyro DOUBLE,
    z_gyro DOUBLE,
    timestamp BIGINT,
    activity_label VARCHAR(20),
    FOREIGN KEY (execution_id)
        REFERENCES executions(execution_id)
);
