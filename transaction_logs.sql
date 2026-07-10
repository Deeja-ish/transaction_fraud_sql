CREATE DATABASE transaction_logs;

USE transaction_logs;

CREATE TABLE raw_transaction_logs(
transaction_id INT,
user_id VARCHAR(50),
purchase_amount VARCHAR(50),
ip_address VARCHAR(50),
billing_country VARCHAR(100),
device_type VARCHAR(50),
transaction_timestamp VARCHAR(50)
);

INSERT INTO raw_transaction_logs (transaction_id, user_id, purchase_amount, ip_address, billing_country, device_type, transaction_timestamp)
VALUES
(5001, 'usr_99', '$1,250.00', '192.168.1.50', '  United States ', 'Desktop', '2026-06-01 14:22:00'),
(5002, 'USR_102', '45.50 usd', '203.0.113.195', 'canada', '  mobile ', '06/01/2026 14:25:12'),
(5003, 'usr_99', '$2,100.00', '192.168.1.50', 'US', 'Desktop', '2026-06-01 14:23:15'), -- Fast velocity transaction!
(5004, 'usr_105', '$12.00', '   12.210.45.88', 'United Kingdom', 'Mbl', '2026-06-02 09:11:00'),
(5001, 'usr_99', '$1,250.00', '192.168.1.50', '  United States ', 'Desktop', '2026-06-01 14:22:00'), -- DUPLICATE LOG
(5005, 'usr_102', '$3,500.00', '45.11.22.33', 'NIGERIA', 'DESKTOP', '06-02-2026 10:45:00'), -- Location jump for usr_102!
(5006, 'usr_110', 'invalid_amount', '198.51.100.12', 'United States', 'Tablet', '2026-06-02 11:00:00'), -- Corrupted amount!
(5007, 'usr_111', '$85.20', '172.56.21.9', 'United States', 'Mobile', '2026-06-02 11:15:00'),
(5008, 'usr_112', '$1,400.00', '88.200.14.5', 'France', 'Desktop', '06/02/2026 11:30:22'),
(5009, 'usr_113', '$22.50', '192.168.1.75', 'United States', 'desktop', '2026-06-03 08:05:00'),
(5010, 'usr_114', '$610.00', '210.45.99.101', 'Japan', 'Tablet', '2026-06-03 09:12:00'),
(5011, 'usr_115', '$1,050.75', '5.44.12.89', 'Germany', 'Mobile', '06-03-2026 10:22:11'),
(5012, 'usr_116', '$5.99', '192.168.1.90', 'United States', 'Mbl', '2026-06-03 11:40:00'),
(5013, 'usr_117', '$999.00', '103.22.45.6', 'India', 'Desktop', '2026-06-03 13:15:00'),
(5014, 'usr_118', '$45.00', '200.100.50.4', 'Brazil', 'Mobile', '06/03/2026 14:02:00'),
(5015, 'usr_119', '$150.00', '151.101.2.4', 'United Kingdom', 'Desktop', '2026-06-04 09:00:00'),
(5016, 'usr_120', '$320.00', '94.200.15.30', 'UAE', 'Tablet', '2026-06-04 10:30:00'),
(5003, 'usr_99', '$2,100.00', '192.168.1.50', 'US', 'Desktop', '2026-06-01 14:23:15'), -- Duplicate
(5017, 'usr_121', '$12.50', '192.168.1.50', 'United States', 'Desktop', '2026-06-04 11:15:00'),
(5018, 'usr_122', '$2,800.00', '203.0.113.50', 'Canada', 'Mobile', '06-04-2026 13:22:00'),
(5019, 'usr_123', '$450.00', '109.45.67.12', 'Italy', 'desktop', '2026-06-04 15:45:00'),
(5020, 'usr_124', '$85.00', '192.168.1.100', 'United States', 'Mobile', '2026-06-05 08:30:00'),
(5021, 'usr_125', '$1,150.00', '45.11.22.99', 'Nigeria', 'Desktop', '06/05/2026 09:12:00'),
(5022, 'usr_126', '$35.99', '172.56.21.88', 'United States', 'Mbl', '2026-06-05 10:40:00'),
(5023, 'usr_127', '$720.00', '88.200.14.99', 'France', 'Tablet', '2026-06-05 11:55:00'),
(5024, 'usr_128', '$2,300.00', '210.45.99.200', 'Japan', 'Desktop', '06-05-2026 14:15:00'),
(5025, 'usr_129', '$18.00', '5.44.12.111', 'Germany', 'Mobile', '2026-06-05 16:30:00'),
(5026, 'usr_130', '$95.00', '103.22.45.99', 'India', 'desktop', '2026-06-06 09:10:00'),
(5027, 'usr_131', '$1,650.00', '200.100.50.88', 'Brazil', 'Desktop', '06/06/2026 10:25:00'),
(5028, 'usr_132', '$40.00', '151.101.2.99', 'United Kingdom', 'Mobile', '2026-06-06 11:45:00'),
(5029, 'usr_133', '$550.00', '94.200.15.88', 'UAE', 'Tablet', '2026-06-06 13:20:00'),
(5030, 'usr_134', '$110.00', '192.168.1.110', 'United States', 'Mbl', '06-06-2026 15:10:00'),
(5021, 'usr_125', '$1,150.00', '45.11.22.99', 'Nigeria', 'Desktop', '06/05/2026 09:12:00'), -- Duplicate
(5031, 'usr_135', '$3,900.00', '203.0.113.88', 'Canada', 'Desktop', '2026-06-07 08:45:00'),
(5032, 'usr_136', '$25.50', '109.45.67.88', 'Italy', 'Mobile', '2026-06-07 10:15:00'),
(5033, 'usr_137', '$1,200.00', '45.11.22.33', 'Nigeria', 'desktop', '06/07/2026 11:30:00'), -- Location match for user 102 but different user?
(5034, 'usr_138', '$75.00', '172.56.21.111', 'United States', 'Mobile', '2026-06-07 13:40:00'),
(5035, 'usr_139', '$430.00', '88.200.14.111', 'France', 'Tablet', '2026-06-07 15:10:00'),
(5036, 'usr_140', '$2,150.00', '210.45.99.222', 'Japan', 'Desktop', '06-07-2026 16:45:00'),
(5037, 'usr_141', '$33.50', '5.44.12.222', 'Germany', 'Mbl', '2026-06-08 09:05:00'),
(5038, 'usr_142', '$880.00', '103.22.45.111', 'India', 'Mobile', '2026-06-08 10:20:00'),
(5039, 'usr_143', '$15.00', '200.100.50.111', 'Brazil', 'desktop', '06/08/2026 11:45:00'),
(5040, 'usr_144', '$620.00', '151.101.2.111', 'United Kingdom', 'Tablet', '2026-06-08 14:10:00'),
(5041, 'usr_145', '$2,700.00', '94.200.15.111', 'UAE', 'Desktop', '2026-06-08 16:00:00'),
(5042, 'usr_146', '$52.00', '192.168.1.120', 'United States', 'Mobile', '06-08-2026 17:30:00'),
(5043, 'usr_147', '$1,350.00', '203.0.113.111', 'Canada', 'desktop', '2026-06-09 08:30:00'),
(5044, 'usr_148', '$95.50', '109.45.67.111', 'Italy', 'Mobile', '2026-06-09 09:55:00'),
(5045, 'usr_149', '$180.00', '192.168.1.130', 'United States', 'Mbl', '06/09/2026 11:10:00'),
(5046, 'usr_150', '$3,100.00', '45.11.22.122', 'Nigeria', 'Desktop', '2026-06-09 13:20:00'),
(5047, 'usr_151', '$42.00', '172.56.21.122', 'United States', 'Tablet', '2026-06-09 15:40:00'),
(5048, 'usr_152', '$890.00', '88.200.14.122', 'France', 'Mobile', '06-09-2026 17:10:00'),
(5049, 'usr_153', '$2,450.00', '210.45.99.233', 'Japan', 'desktop', '2026-06-10 08:15:00'),
(5050, 'usr_154', '$65.00', '5.44.12.233', 'Germany', 'Desktop', '2026-06-10 09:45:00'),
(5501, 'usr_201', '$15.30', '185.220.101.5', 'Germany', 'Desktop', '2026-06-10 10:00:00'),
(5502, 'usr_201', '$2,999.99', '185.220.101.5', 'Germany', 'Desktop', '2026-06-10 10:01:30'), -- High velocity bot?
(5503, 'usr_202', '$45.00', '192.168.1.150', 'United States', 'Mobile', '06/10/2026 11:20:00'),
(5504, 'usr_202', '$1,850.00', '93.115.95.4', 'Russia', 'Desktop', '2026-06-10 11:22:15'), -- Impossible travel anomaly!
(5505, 'usr_203', '$720.00', '103.22.45.150', 'India', 'Tablet', '2026-06-10 13:40:00'),
(5506, 'usr_204', '$120.00', '200.100.50.150', 'Brazil', 'Mbl', '06-10-2026 15:10:00'),
(5507, 'usr_205', '$3,400.00', '151.101.2.150', 'United Kingdom', 'Desktop', '2026-06-10 16:35:00'),
(5508, 'usr_206', '$28.50', '94.200.15.150', 'UAE', 'Mobile', '2026-06-11 08:20:00'),
(5509, 'usr_207', '$910.00', '192.168.1.160', 'United States', 'desktop', '06/11/2026 09:45:00'),
(5510, 'usr_208', '$1,100.00', '203.0.113.150', 'Canada', 'Tablet', '2026-06-11 11:15:00'),
(5511, 'usr_209', '$55.00', '109.45.67.150', 'Italy', 'Mobile', '2026-06-11 13:30:00'),
(5512, 'usr_210', '$1,750.00', '45.11.22.150', 'Nigeria', 'Desktop', '06-11-2026 15:20:00'),
(5502, 'usr_201', '$2,999.99', '185.220.101.5', 'Germany', 'Desktop', '2026-06-10 10:01:30'), -- Duplicate
(5513, 'usr_211', '$82.00', '172.56.21.150', 'United States', 'Mbl', '2026-06-11 16:55:00'),
(5514, 'usr_212', '$2,200.00', '88.200.14.150', 'France', 'Desktop', '2026-06-12 09:10:00'),
(5515, 'usr_213', '$4,100.00', '210.45.99.250', 'Japan', 'Tablet', '06/12/2026 10:35:00'),
(5516, 'usr_214', '$14.99', '5.44.12.250', 'Germany', 'Mobile', '2026-06-12 11:50:00'),
(5517, 'usr_215', '$630.00', '103.22.45.250', 'India', 'desktop', '2026-06-12 14:15:00'),
(5518, 'usr_216', '$125.00', '200.100.50.250', 'Brazil', 'Mobile', '06-12-2026 16:00:00'),
(5519, 'usr_217', '$1,950.00', '151.101.2.250', 'United Kingdom', 'Desktop', '2026-06-12 17:25:00'),
(5520, 'usr_218', '$45.00', '94.200.15.250', 'UAE', 'Mbl', '2026-06-13 08:40:00'),
(5521, 'usr_219', '$3,250.00', '192.168.1.170', 'United States', 'Desktop', '06/13/2026 10:05:00'),
(5522, 'usr_220', '$78.00', '203.0.113.170', 'Canada', 'Mobile', '2026-06-13 11:30:00'),
(5523, 'usr_221', '$1,300.00', '109.45.67.170', 'Italy', 'Tablet', '2026-06-13 13:55:00'),
(5524, 'usr_222', '$92.50', '172.56.21.170', 'United States', 'desktop', '06-13-2026 15:40:00'),
(5525, 'usr_223', '$2,600.00', '88.200.14.170', 'France', 'Mobile', '2026-06-13 17:10:00'),
(5526, 'usr_224', '$310.00', '210.45.99.170', 'Japan', 'Desktop', '2026-06-14 09:15:00'),
(5527, 'usr_225', '$19.99', '5.44.12.170', 'Germany', 'Mbl', '06/14/2026 10:45:00'),
(5528, 'usr_226', '$840.00', '103.22.45.170', 'India', 'Mobile', '2026-06-14 12:00:00'),
(5529, 'usr_227', '$1,450.00', '200.100.50.170', 'Brazil', 'Tablet', '2026-06-14 14:25:00'),
(5530, 'usr_228', '$62.50', '151.101.2.170', 'United Kingdom', 'desktop', '06-14-2026 16:10:00'),
(5519, 'usr_217', '$1,950.00', '151.101.2.250', 'United Kingdom', 'Desktop', '2026-06-12 17:25:00'), -- Duplicate
(5531, 'usr_229', '$3,700.00', '94.200.15.170', 'UAE', 'Desktop', '2026-06-15 08:30:00'),
(5532, 'usr_230', '$12.00', '192.168.1.180', 'United States', 'Mobile', '2026-06-15 09:55:00'),
(5533, 'usr_231', '$1,250.00', '203.0.113.180', 'Canada', 'Mbl', '06/15/2026 11:15:00'),
(5534, 'usr_232', '$88.00', '109.45.67.180', 'Italy', 'Desktop', '2026-06-15 13:40:00'),
(5535, 'usr_233', '$2,150.00', '172.56.21.180', 'United States', 'Tablet', '2026-06-15 15:55:00'),
(5536, 'usr_234', '$34.50', '88.200.14.180', 'France', 'desktop', '06-15-2026 17:20:00'),
(5537, 'usr_235', '$940.00', '210.45.99.180', 'Japan', 'Mobile', '2026-06-16 08:20:00'),
(5538, 'usr_236', '$1,550.00', '5.44.12.180', 'Germany', 'Desktop', '2026-06-16 09:45:00');

SELECT * FROM raw_transaction_logs;

-- explore my data 
SELECT DISTINCT device_type, COUNT(*) as total_category_device
FROM raw_transaction_logs
GROUP BY device_type;

SELECT DISTINCT billing_country, COUNT(*) as total_billing_country
FROM raw_transaction_logs
GROUP BY billing_country;

-- exploring the purchase amount table
SELECT purchase_amount
FROM raw_transaction_logs 
WHERE purchase_amount LIKE "%$%" OR purchase_amount LIKE "%USD%" OR purchase_amount LIKE "invalid_amount";

SELECT COUNT(*) as total_rows
from raw_transaction_logs;

SELECT COUNT(DISTINCT transaction_id)  as unique_rows, (COUNT(*) - COUNT(DISTINCT transaction_id))
from raw_transaction_logs;

-- explore the transaction column
SELECT 
SUM(transaction_timestamp LIKE "%-%") AS  hypen_count,
SUM(transaction_timestamp LIKE "%/%") as slash_count
FROM raw_transaction_logs;

SELECT transaction_timestamp, CHAR_LENGTH(transaction_timestamp) as max_length
from raw_transaction_logs 
ORDER BY CHAR_LENGTH(transaction_timestamp) DESC
LIMIT 1;

SELECT transaction_timestamp, CHAR_LENGTH(transaction_timestamp) as min_length
from raw_transaction_logs 
ORDER BY CHAR_LENGTH(transaction_timestamp) ASC
LIMIT 1;

-- time to clean the data using CTE
WITH cleaned_transaction_logs AS (
SELECT DISTINCT transaction_id AS new_transaction_id, LOWER(user_id) as new_user_id,
		REPLACE(REPLACE(REPLACE(REPLACE(TRIM(device_type), "mobile", "Mobile"), "Mbl", "Mobile"), 'desktop', "Desktop"), "DESKTOP", "Desktop")as new_device_type,
        REPLACE(REPLACE(REPLACE(TRIM(billing_country), "NIGERIA", "Nigeria"), "US", "United States"), "canada", "Canada")as new_billing_country,
        CAST(
        CASE WHEN purchase_amount = "invalid_amount" THEN "0.00" ELSE REPLACE(REPLACE(REPLACE(TRIM(purchase_amount), ",", ""), "$", ""), "usd", "") END AS DECIMAL(10, 2)) AS new_purchase_amount, 
        CASE WHEN transaction_timestamp LIKE "%/%" THEN STR_TO_DATE(transaction_timestamp, "%m/%d/%Y %H:%i:%s")
			WHEN transaction_timestamp LIKE "%____-__-__%" THEN STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s")
            WHEN transaction_timestamp LIKE "%__-__-___%" THEN str_to_date(transaction_timestamp, '%m-%d-%Y %H:%i:%s')
            ELSE STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s") END AS new_transaction_timestamp
FROM raw_transaction_logs
) 
SELECT new_transaction_id, new_device_type, new_billing_country, new_purchase_amount, new_transaction_timestamp
FROM cleaned_transaction_logs;

WITH cleaned_transaction_logs AS (
SELECT DISTINCT transaction_id AS new_transaction_id, LOWER(user_id) AS new_user_id,
		REPLACE(REPLACE(REPLACE(REPLACE(TRIM(device_type), "mobile", "Mobile"), "Mbl", "Mobile"), 'desktop', "Desktop"), "DESKTOP", "Desktop")as new_device_type,
        REPLACE(REPLACE(REPLACE(TRIM(billing_country), "NIGERIA", "Nigeria"), "US", "United States"), "canada", "Canada")as new_billing_country,
        CAST(
        CASE WHEN purchase_amount = "invalid_amount" THEN "0.00" ELSE REPLACE(REPLACE(REPLACE(TRIM(purchase_amount), ",", ""), "$", ""), "usd", "") END AS DECIMAL(10, 2)) AS new_purchase_amount, 
        CASE WHEN transaction_timestamp LIKE "%/%" THEN STR_TO_DATE(transaction_timestamp, "%m/%d/%Y %H:%i:%s")
			WHEN transaction_timestamp LIKE "%____-__-__%" THEN STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s")
            WHEN transaction_timestamp LIKE "%__-__-___%" THEN str_to_date(transaction_timestamp, '%m-%d-%Y %H:%i:%s')
            ELSE STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s") END AS new_transaction_timestamp
FROM raw_transaction_logs
) 
Select distinct new_billing_country 
from cleaned_transaction_logs;

--  now i want to get transactions that are not right
WITH cleaned_transaction_logs AS (
SELECT DISTINCT transaction_id AS new_transaction_id, LOWER(user_id) as new_user_id,
		REPLACE(REPLACE(REPLACE(REPLACE(TRIM(device_type), "mobile", "Mobile"), "Mbl", "Mobile"), 'desktop', "Desktop"), "DESKTOP", "Desktop")as new_device_type,
        REPLACE(REPLACE(REPLACE(TRIM(billing_country), "NIGERIA", "Nigeria"), "US", "United States"), "canada", "Canada")as new_billing_country,
        CAST(
        CASE WHEN purchase_amount = "invalid_amount" THEN "0.00" ELSE REPLACE(REPLACE(REPLACE(TRIM(purchase_amount), ",", ""), "$", ""), "usd", "") END AS DECIMAL(10, 2)) AS new_purchase_amount, 
        CASE WHEN transaction_timestamp LIKE "%/%" THEN STR_TO_DATE(transaction_timestamp, "%m/%d/%Y %H:%i:%s")
			WHEN transaction_timestamp LIKE "%____-__-__%" THEN STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s")
            WHEN transaction_timestamp LIKE "%__-__-___%" THEN str_to_date(transaction_timestamp, '%m-%d-%Y %H:%i:%s')
            ELSE STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s") END AS new_transaction_timestamp
FROM raw_transaction_logs
) 
SELECT new_user_id, COUNT(*) AS total_transaction_per_user, 
MIN(new_transaction_timestamp) AS first_transaction, 
MAX(new_transaction_timestamp) AS last_transaction,
timestampdiff(MINUTE, MIN(new_transaction_timestamp), MAX(new_transaction_timestamp)) as minutes_between
FROM cleaned_transaction_logs
GROUP BY new_user_id
HAVING count(*) > 1 AND timestampdiff(MINUTE, MIN(new_transaction_timestamp), MAX(new_transaction_timestamp)) < 10;

-- check transaction in different country
WITH cleaned_transaction_logs AS (
SELECT DISTINCT transaction_id AS new_transaction_id, LOWER(user_id) as new_user_id,
		REPLACE(REPLACE(REPLACE(REPLACE(TRIM(device_type), "mobile", "Mobile"), "Mbl", "Mobile"), 'desktop', "Desktop"), "DESKTOP", "Desktop")as new_device_type,
        REPLACE(REPLACE(REPLACE(TRIM(billing_country), "NIGERIA", "Nigeria"), "US", "United States"), "canada", "Canada")as new_billing_country,
        CAST(
        CASE WHEN purchase_amount = "invalid_amount" THEN "0.00" ELSE REPLACE(REPLACE(REPLACE(TRIM(purchase_amount), ",", ""), "$", ""), "usd", "") END AS DECIMAL(10, 2)) AS new_purchase_amount, 
        CASE WHEN transaction_timestamp LIKE "%/%" THEN STR_TO_DATE(transaction_timestamp, "%m/%d/%Y %H:%i:%s")
			WHEN transaction_timestamp LIKE "%____-__-__%" THEN STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s")
            WHEN transaction_timestamp LIKE "%__-__-___%" THEN str_to_date(transaction_timestamp, '%m-%d-%Y %H:%i:%s')
            ELSE STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s") END AS new_transaction_timestamp
FROM raw_transaction_logs
) 
SELECT t1.new_user_id, t1.new_billing_country as country1, 
t2.new_billing_country as country2,
t1.new_transaction_timestamp as transaction_1, 
t2.new_transaction_timestamp as transaction_2,
TIMESTAMPDIFF(MINUTE, t1.new_transaction_timestamp, t2.new_transaction_timestamp) AS minutes_diff
FROM cleaned_transaction_logs t1
JOIN cleaned_transaction_logs t2 ON t1.new_user_id = t2.new_user_id AND t1.new_billing_country <> t2.new_billing_country 
AND t1.new_transaction_timestamp <> t2.new_transaction_timestamp
WHERE TIMESTAMPDIFF(MINUTE, t1.new_transaction_timestamp, t2.new_transaction_timestamp) <= 30;

INSERT INTO raw_transaction_logs (transaction_id, user_id, purchase_amount, ip_address, billing_country, device_type, transaction_timestamp) VALUES
-- Botnet Attack Wave 1: User 201 multi-country pivot
(5601, 'usr_201', '$4,200.00', '185.220.101.5', 'Germany', 'Desktop', '2026-06-25 10:02:00'),
(5602, 'usr_201', '$150.00', '192.168.1.50', 'US', 'Desktop', '2026-06-25 10:04:15'), -- IMPOSSIBLE TRAVEL!
(5603, 'USR_201', '89.99 usd', '45.11.22.33', 'nigeria', 'mbl', '2026-06-25 10:05:00'), -- IMPOSSIBLE TRAVEL / MIXED CASING!

-- Botnet Attack Wave 2: Rapid Velocity Bursts
(5604, 'usr_300', '$1,100.50', '94.200.15.8', 'UAE', 'Tablet', '06/25/2026 11:15:00'),
(5605, 'usr_300', '$3,500.00', '94.200.15.8', 'UAE', 'Tablet', '2026-06-25 11:15:45'), -- 45 seconds later!
(5606, 'usr_300', '$920.00', '94.200.15.8', 'UAE', 'Tablet', '06-25-2026 11:16:30'), -- 45 seconds later!

-- Structural Noise & Trash Data Filters
(5607, 'usr_301', 'invalid_amount', '192.168.1.99', 'United States', 'Desktop', '2026-06-25 11:30:00'),
(5608, 'usr_302', '$14.99', '172.56.21.4', '  United States ', '   mobile ', '2026-06-25 12:00:00'),
(5609, 'usr_303', '$2,850.00', '88.200.14.2', 'France', 'Mbl', '06/25/2026 12:15:22'),

-- Botnet Attack Wave 3: Automated Script Swarm (User 304)
(5610, 'usr_304', '$75.00', '203.0.113.44', 'Canada', 'Desktop', '2026-06-25 13:40:00'),
(5611, 'usr_304', '$620.00', '203.0.113.44', 'Canada', 'Desktop', '2026-06-25 13:41:10'),
(5612, 'usr_304', '$1,050.00', '103.22.45.12', 'India', 'Desktop', '2026-06-25 13:43:00'), -- Country flip!

-- Double-logging Duplication Noise
(5610, 'usr_304', '$75.00', '203.0.113.44', 'Canada', 'Desktop', '2026-06-25 13:40:00'), -- Perfect duplicate
(5611, 'usr_304', '$620.00', '203.0.113.44', 'Canada', 'Desktop', '2026-06-25 13:41:10'); -- Perfect duplicate

 
