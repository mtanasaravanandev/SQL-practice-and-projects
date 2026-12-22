CREATE DATABASE IF NOT EXISTS plastic_mfg_db;
USE plastic_mfg_db;

DROP TABLE IF EXISTS production_batches;

CREATE TABLE production_batches (
    batch_id INT PRIMARY KEY AUTO_INCREMENT,
    sku_code VARCHAR(30) NOT NULL,
    item_type ENUM('container', 'cap') NOT NULL,
    resin_grade VARCHAR(20) NOT NULL,
    produced_qty INT NOT NULL,
    rejected_qty INT NOT NULL DEFAULT 0,
    unit_cost DECIMAL(6, 3) NOT NULL,
    production_date DATE NOT NULL,
    shift_end_at DATETIME NOT NULL
);

INSERT INTO production_batches
    (sku_code, item_type, resin_grade, produced_qty, rejected_qty, unit_cost, production_date, shift_end_at)
VALUES
    ('cnt-500ml-hdpe', 'container', 'HDPE', 12000, 180, 0.145, '2026-12-10', '2026-12-10 06:30:00'),
    ('cap-38mm-pp',    'cap',       'PP',   25000, 310, 0.028, '2026-12-11', '2026-12-11 06:15:00'),
    ('cnt-1000ml-pet', 'container', 'PET',   9500, 420, 0.210, '2026-12-14', '2026-12-14 22:45:00'),
    ('cap-28mm-hdpe',  'cap',       'HDPE', 30000, 150, 0.022, '2026-12-18', '2026-12-18 06:00:00'),
    ('cnt-250ml-pp',   'container', 'PP',   15400, 260, 0.118, '2026-12-20', '2026-12-20 18:20:00');