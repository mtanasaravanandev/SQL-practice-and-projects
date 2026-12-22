/*
  Database: plastic_mfg_db
  Table:    production_batches
  Topic:    String & numeric transforms + WHERE + ORDER BY (Drill A)
  Pipeline: SELECT -> FROM -> WHERE -> ORDER BY
*/

USE plastic_mfg_db;

-- Step 1: Pull sku_code in uppercase as sku_upper.
SELECT
  UPPER(sku_code) AS sku_upper
FROM production_batches;

-- Step 2: Add spec_label combining item_type and resin_grade with ' - '.
SELECT
  UPPER(sku_code) AS sku_upper,
  CONCAT(item_type, ' - ', resin_grade) AS spec_label
FROM production_batches;

-- Step 3 (Final Drill A Query): Add total_cost_est (rounded to 2 decimals),
-- filter to batches with rejections (rejected_qty > 0), and sort highest cost first.
SELECT
  UPPER(sku_code) AS sku_upper,
  CONCAT(item_type, ' - ', resin_grade) AS spec_label,
  ROUND(produced_qty * unit_cost, 2) AS total_cost_est
FROM production_batches
WHERE rejected_qty > 0
ORDER BY total_cost_est DESC;