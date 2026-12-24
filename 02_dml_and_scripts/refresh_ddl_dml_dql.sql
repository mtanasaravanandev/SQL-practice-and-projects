-- DDL ( CREATE DATABASE + USE DATABASE + CREATE TABLE + USE TABLE + ALTER TABLE)
DROP TABLE refresh_batches
CREATE TABLE refresh_batches
(
batch_id INT PRIMARY KEY,
sku_code VARCHAR(50) NOT NULL,
produced_qty INT DEFAULT 0
)

-- DML (INSERT + UPDATE
INSERT INTO refresh_batches
(batch_id, sku_code, produced_qty)
VALUES
(101, 'CNT-1L-PET',500),
(102, 'CAP-28MM-PP', DEFAULT);

UPDATE refresh_batches
SET produced_qty = 250
WHERE batch_id = 102;

-- DQL (SELECT + FROM + WHERE + ORDER BY)
SELECT batch_id, sku_code, produced_qty
FROM refresh_batches
WHERE produced_qty >= 250
ORDER BY produced_qty DESC;

-- DML (DELETE)
DELETE FROM refresh_batches
WHERE batch_id = 102;
