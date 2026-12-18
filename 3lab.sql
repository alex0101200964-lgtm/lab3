-- 1. LEFT JOIN: все зарегистрированные товары; если размещения нет,
-- поля размещения будут NULL.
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

-- 2. RIGHT JOIN: все строки размещения; если товар не зарегистрирован,
-- столбцы товара будут NULL. Строка с product_code=999 выявляет нарушение.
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
ORDER BY pl.product_code, pl.shipment_date