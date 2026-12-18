ALTER TABLE placement DROP CONSTRAINT fk_placement_product;

INSERT INTO placement
    (warehouse_no, product_code, package_count, shipment_date, weight, receipt_confirmed)
VALUES
    (9, 999, 2, '2026-12-01', 1.50, FALSE);

INSERT INTO product (product_code, name)
VALUES (111, 'Тестовый товар без размещения');

-- 1. RIGHT JOIN: все зарегистрированные товары.
-- Если у товара нет размещения, поля placement будут NULL.
SELECT
    p.product_code,
    p.name AS product_name,
    pl.warehouse_no,
    pl.package_count,
    pl.shipment_date,
    pl.weight,
    pl.receipt_confirmed
FROM product AS p
LEFT JOIN placement AS pl
    ON pl.product_code = p.product_code
ORDER BY p.product_code, pl.shipment_date;

-- 2. LEFT JOIN: все размещения.
-- Для незарегистрированного товара 999 поля product будут NULL.
SELECT
    p.product_code AS registered_product_code,
    p.name AS product_name,
    pl.product_code AS placement_product_code,
    pl.warehouse_no,
    pl.package_count,
    pl.shipment_date,
    pl.weight,
    pl.receipt_confirmed
FROM product AS p
RIGHT JOIN placement AS pl
    ON pl.product_code = p.product_code
ORDER BY pl.product_code, pl.shipment_date;
